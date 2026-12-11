// Lists the grammar rules that tokenizing real code spends its time in, by
// kind of code, and how many of the grammar's rules each kind reaches.
//
// TextMate tries the rules that may start at a position together, as one
// scanner. Each search here is answered by a real scanner and timed, and then
// each regex is tried alone at every position that search tried it at, so a
// regex is charged for the work the scanner did with it. Searching each regex
// alone to the end of the line, as textmate-tester does, charges a regex that
// seldom matches for positions the scanner never reaches.
//
// Usage: ts-node src/profile.ts [file...] [--top N]
// Given files replace the corpus.
import * as fs from "fs";
import * as oniguruma from "vscode-oniguruma";
import * as textmate from "vscode-textmate";
import { CorpusKind, corpus, givenFiles } from "./corpus";
import { MarkedGrammar, markedGrammars, rulesReachedBy } from "./markedGrammars";
import { loadOniguruma } from "./oniguruma";
import { Grammars, freshGrammar, systemVerilogScopeName, tokensOf } from "./testTokens";
import { forEachPattern, regexesOf } from "./walk";

function parseArguments(args: string[]): { files: string[]; top: number } {
  const files: string[] = [];
  let top = 20;
  for (let i = 0; i < args.length; i++) {
    if (args[i] === "--top") {
      top = Number(args[++i]);
      if (!Number.isInteger(top) || top < 1) {
        throw new Error("--top takes a whole number from 1");
      }
    } else if (fs.existsSync(args[i]) && fs.statSync(args[i]).isFile()) {
      files.push(args[i]);
    } else {
      throw new Error(`${args[i]} is not a file`);
    }
  }
  return { files, top };
}

// The regex as vscode-textmate hands it to a scanner where a rule holds \A or
// \G: each anchor is kept where the position allows it and replaced by
// U+FFFF, which never matches, where it does not (RegExpSource in rule.ts)
function anchorVariants(regex: string): string[] {
  const neverMatches = String.fromCharCode(0xffff);
  if (!/\\[AG]/.test(regex)) {
    return [regex];
  }
  const variants: string[] = [];
  for (const allowA of [true, false]) {
    for (const allowG of [true, false]) {
      let variant = "";
      for (let i = 0; i < regex.length; i++) {
        if (regex[i] === "\\" && i + 1 < regex.length) {
          const next = regex[i + 1];
          variant += (next === "A" && !allowA) || (next === "G" && !allowG) ? neverMatches : `\\${next}`;
          i++;
        } else {
          variant += regex[i];
        }
      }
      variants.push(variant);
    }
  }
  return variants;
}

// Where each regex of the grammar is written, by the regex as a scanner gets it.
// A rule the build copies is placed where the rule it copies is written, so a
// regex the copy keeps is written once.
function placesOfRegexes({ tmLanguage, paths }: MarkedGrammar): Map<string, string[]> {
  const places = new Map<string, Set<string>>();
  forEachPattern(tmLanguage, (pattern, path) => {
    for (const { regexKey, regex } of regexesOf(pattern)) {
      const place = `${paths.get(pattern) ?? path}.${regexKey}`;
      for (const variant of anchorVariants(regex)) {
        places.set(variant, (places.get(variant) ?? new Set()).add(place));
      }
    }
  });
  return new Map([...places].map(([regex, written]) => [regex, [...written]]));
}

// The time spent trying each regex, and at how many positions it was tried
interface RegexTime {
  milliseconds: number;
  positions: number;
}

// What one kind cost: the real searches, and each regex's part of them
interface Times {
  searchMilliseconds: number;
  regexes: Map<string, RegexTime>;
}

// vscode-oniguruma searches a string shorter than this many UTF-8 bytes with
// Oniguruma's regset, position by position: at each position it tries every
// regex in order, and stops at the first that matches. A longer string is
// searched with each regex alone, from the start to its own first match, with
// a cache per regex. (findNextOnigScannerMatch in src/onig.cc)
const regsetLimit = 1000;

// The time of one call into Oniguruma that does no work, measured once, so
// that a regex tried at many positions is not charged for the calls
function millisecondsPerCall(): number {
  const scanner = new oniguruma.OnigScanner(["\\G(?!)"]);
  const text = new oniguruma.OnigString("x".repeat(80));
  const calls = 100000;
  const start = performance.now();
  for (let i = 0; i < calls; i++) {
    scanner.findNextMatchSync(text, i % 80);
  }
  const milliseconds = (performance.now() - start) / calls;
  text.dispose();
  scanner.dispose();
  return milliseconds;
}

// An Oniguruma library whose scanners answer as vscode-oniguruma's do, and
// charge each regex for the positions that search tried it at
function timingOnigLib(times: Times): textmate.IOnigLib {
  const perCall = millisecondsPerCall();
  const timeOf = (pattern: string): RegexTime => {
    const time = times.regexes.get(pattern) ?? { milliseconds: 0, positions: 0 };
    times.regexes.set(pattern, time);
    return time;
  };
  return {
    createOnigScanner: (patterns) => {
      const scanner = new oniguruma.OnigScanner(patterns);
      // Each regex tried at one position only, as the regset tries it
      const atPosition = patterns.map((pattern) => new oniguruma.OnigScanner([`\\G(?:${pattern})`]));
      // Each regex searched on its own, as a long string is
      const alone = patterns.map((pattern) => new oniguruma.OnigScanner([pattern]));
      const timesOfPatterns = patterns.map(timeOf);
      return {
        findNextMatchSync: (text: oniguruma.OnigString, start: number, options: number) => {
          const before = performance.now();
          const match = scanner.findNextMatchSync(text, start, options);
          times.searchMilliseconds += performance.now() - before;
          const { content } = text;
          const searchedAlone = Buffer.byteLength(content) >= regsetLimit;
          for (let index = 0; index < patterns.length; index++) {
            if (searchedAlone) {
              const started = performance.now();
              alone[index].findNextMatchSync(text, start, options);
              timesOfPatterns[index].milliseconds += performance.now() - started;
              timesOfPatterns[index].positions++;
              continue;
            }
            // At the matching position, the regexes after the one that
            // matched are not tried
            const end = match === null ? content.length : match.captureIndices[0].start - (index > match.index ? 1 : 0);
            const started = performance.now();
            for (let position = start; position <= end; position++) {
              atPosition[index].findNextMatchSync(text, position, options);
            }
            const tried = Math.max(0, end - start + 1);
            timesOfPatterns[index].milliseconds += Math.max(0, performance.now() - started - tried * perCall);
            timesOfPatterns[index].positions += tried;
          }
          return match;
        },
        dispose: () => [scanner, ...atPosition, ...alone].forEach((each) => each.dispose()),
      };
    },
    createOnigString: (text) => new oniguruma.OnigString(text),
  };
}

// What one kind of code reaches and where its time goes, with a grammar loaded
// afresh so that its scanners time this kind alone
async function profileKind(
  kind: CorpusKind,
  grammars: Grammars,
  marked: MarkedGrammar,
  places: Map<string, string[]>,
  top: number
): Promise<void> {
  const files = await kind.files();
  const times: Times = { searchMilliseconds: 0, regexes: new Map() };
  const { grammar, dispose } = await freshGrammar(grammars, Promise.resolve(timingOnigLib(times)), systemVerilogScopeName);
  const reached = new Set<string>();
  try {
    for (const lines of files) {
      rulesReachedBy(tokensOf(grammar, lines)).forEach((rule) => reached.add(rule));
    }
  } finally {
    dispose();
  }
  const lines = files.reduce((sum, file) => sum + file.length, 0);
  console.log(`${kind.name}: ${lines} lines, reaches ${reached.size} of ${marked.rules.size} rules`);
  const total = [...times.regexes.values()].reduce((sum, time) => sum + time.milliseconds, 0);
  console.log(
    `  searches took ${times.searchMilliseconds.toFixed(0)} ms; the regexes tried alone at the same positions, ${total.toFixed(0)} ms`
  );
  const slowest = [...times.regexes].sort(([, a], [, b]) => b.milliseconds - a.milliseconds).slice(0, top);
  for (const [regex, { milliseconds, positions }] of slowest) {
    const share = `${((milliseconds / total) * 100).toFixed(1)}%`.padStart(6);
    const written = places.get(regex) ?? [`a regex no rule holds as written: ${regex.slice(0, 60)}`];
    console.log(`  ${share}  ${String(positions).padStart(9)} positions  ${written.join(", ")}`);
  }
  console.log("");
}

async function main(): Promise<void> {
  const { files, top } = parseArguments(process.argv.slice(2));
  await loadOniguruma();
  const { grammars, marked } = markedGrammars();
  const systemVerilog = marked.find(({ tmLanguage }) => tmLanguage.scopeName === systemVerilogScopeName);
  if (systemVerilog === undefined) {
    throw new Error(`No grammar here has ${systemVerilogScopeName}`);
  }
  const places = placesOfRegexes(systemVerilog);
  const kinds = files.length > 0 ? [givenFiles(files)] : corpus;
  console.log("Share of the time spent searching with each regex, and where the regex is written");
  console.log("");
  for (const kind of kinds) {
    await profileKind(kind, grammars, systemVerilog, places, top);
  }
}

main().catch((error: Error) => {
  console.error(error.message);
  process.exitCode = 1;
});
