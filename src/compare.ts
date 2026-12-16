// Lists every token of the tests whose scopes differ between the grammars of a
// git ref and the grammars of this tree. The tests check only the tokens they
// assert, and a change to a shared rule moves tokens no test asserts.
//
// Usage: ts-node src/compare.ts [ref] [--max-entries N] [--summary-file path]
// The ref defaults to where this branch left origin/main. Build this tree
// first; the ref is built here, with its own build code.
import * as fs from "fs";
import * as textmate from "vscode-textmate";
import { loadOniguruma } from "./oniguruma";
import { commitToCompare, grammarsAt, readGrammars } from "./refGrammars";
import { Grammars, grammarLoaderOf, readTestCode, testFiles, tokensOf } from "./testTokens";

interface Change {
  line: number;
  text: string;
  base: string[];
  head: string[];
}

// What one test file gives, which is the tokens that changed or why it was
// skipped
interface FileResult {
  file: string;
  changes: Change[];
  missing?: string;
}

function parseArguments(args: string[]): {
  ref: string | undefined;
  maxEntries: number;
  summaryFile: string | undefined;
} {
  let ref: string | undefined;
  let maxEntries = Infinity;
  let summaryFile: string | undefined;
  for (let i = 0; i < args.length; i++) {
    if (args[i] === "--max-entries") {
      maxEntries = Number(args[++i]);
      if (!Number.isInteger(maxEntries) || maxEntries < 0) {
        throw new Error("--max-entries takes a whole number");
      }
    } else if (args[i] === "--summary-file") {
      summaryFile = args[++i];
      if (!summaryFile || summaryFile.startsWith("--")) {
        throw new Error("--summary-file takes a file path");
      }
    } else if (ref === undefined) {
      ref = args[i];
    } else {
      throw new Error(`Unexpected argument ${args[i]}`);
    }
  }
  return { ref, maxEntries, summaryFile };
}

// One side of the comparison, and how it loads the grammar of a scope
interface Side {
  label: string;
  loadGrammar: (scopeName: string) => Promise<textmate.IGrammar | null>;
}

function sideOf(label: string, grammars: Grammars, onigLib: Promise<textmate.IOnigLib>): Side {
  return { label, loadGrammar: grammarLoaderOf(grammars, onigLib) };
}

// The scope stack of every character of every line, the lines given in order.
function scopesOf(grammar: textmate.IGrammar, lines: string[]): string[][][] {
  const tokens = tokensOf(grammar, lines);
  return lines.map((line, index) => {
    const scopes: string[][] = [];
    for (const token of tokens[index]) {
      for (let i = token.startIndex; i < Math.min(token.endIndex, line.length); i++) {
        scopes[i] = token.scopes;
      }
    }
    return scopes;
  });
}

// Each run of non-space characters over which both stacks stay the same and
// differ from each other.
function changesOnLine(line: number, text: string, base: string[][], head: string[][]): Change[] {
  const changes: Change[] = [];
  let run: { start: number; base: string; head: string } | undefined;
  for (let i = 0; i <= text.length; i++) {
    const baseKey = base[i]?.join(" ");
    const headKey = head[i]?.join(" ");
    const differs = i < text.length && !/\s/.test(text[i]) && baseKey !== headKey;
    if (run !== undefined && (!differs || baseKey !== run.base || headKey !== run.head)) {
      changes.push({ line, text: text.slice(run.start, i), base: base[run.start], head: head[run.start] });
      run = undefined;
    }
    if (differs && run === undefined) {
      run = { start: i, base: baseKey, head: headKey };
    }
  }
  return changes;
}

async function compareFile(file: string, base: Side, head: Side): Promise<FileResult> {
  const { scopeName, lines: kept } = readTestCode(file);
  const baseGrammar = await base.loadGrammar(scopeName);
  const headGrammar = await head.loadGrammar(scopeName);
  if (baseGrammar === null || headGrammar === null) {
    return { file, changes: [], missing: `${(baseGrammar === null ? base : head).label} has no grammar for ${scopeName}` };
  }
  const texts = kept.map(({ text }) => text);
  const baseScopes = scopesOf(baseGrammar, texts);
  const headScopes = scopesOf(headGrammar, texts);
  const changes = kept.flatMap(({ text, line }, i) => changesOnLine(line, text, baseScopes[i], headScopes[i]));
  return { file, changes };
}

function print(results: FileResult[], maxEntries: number): void {
  const changes = results.flatMap(({ file, changes }) => changes.map((change) => ({ file, ...change })));
  for (const { file, missing } of results) {
    if (missing !== undefined) {
      console.log(`${file}: ${missing}`);
    }
  }
  for (const change of changes.slice(0, maxEntries)) {
    // Each stack from the last scope the two share, which is never past the root
    let shared = 0;
    while (shared < change.base.length - 1 && change.base[shared + 1] === change.head[shared + 1]) {
      shared++;
    }
    console.log(`${change.file}:${change.line}  ${change.text}`);
    console.log(`  - ${change.base.slice(shared).join(" ")}`);
    console.log(`  + ${change.head.slice(shared).join(" ")}`);
  }
  if (changes.length > maxEntries) {
    console.log(`... ${changes.length - maxEntries} more; run npm run compare for all of them`);
  }
  const files = new Set(changes.map((change) => change.file)).size;
  console.log(changes.length === 0 ? "No scope changed" : `${changes.length} tokens changed in ${files} files`);
}

// The changed portion of two scope stacks and its unchanged context.
interface ScopeDelta {
  prefix: string[];
  before: string[];
  after: string[];
  suffix: string[];
}

// Remove the common prefix and suffix without allowing them to overlap.
function scopeDelta(base: string[], head: string[]): ScopeDelta {
  let prefix = 0;
  let suffix = 0;

  while (
    prefix < Math.min(base.length, head.length) &&
    base[prefix] === head[prefix]
  ) {
    prefix++;
  }

  while (
    suffix < Math.min(base.length, head.length) - prefix &&
    base[base.length - suffix - 1] === head[head.length - suffix - 1]
  ) {
    suffix++;
  }

  return {
    prefix: base.slice(0, prefix),
    before: base.slice(prefix, base.length - suffix),
    after: head.slice(prefix, head.length - suffix),
    suffix: base.slice(base.length - suffix),
  };
}

function groupBy<T>(items: T[], keyOf: (item: T) => string): Map<string, T[]> {
  const groups = new Map<string, T[]>();

  for (const item of items) {
    const key = keyOf(item);
    const group = groups.get(key);

    if (group === undefined) {
      groups.set(key, [item]);
    } else {
      group.push(item);
    }
  }

  return groups;
}

// Group identical scope transitions, retaining their distinct contexts.
// Only representative examples are truncated, not transitions or contexts.
function summarize(results: FileResult[]): string {
  const changes = results.flatMap(({ file, changes }) =>
    changes.map((change) => ({
      file,
      ...change,
      delta: scopeDelta(change.base, change.head),
    }))
  );

  const transitions = groupBy(changes, ({ delta }) =>
    JSON.stringify([delta.before, delta.after])
  );

  const files = new Set(changes.map(({ file }) => file));

  const lines: string[] = [
    `${changes.length} changed spans`,
    `${files.size} affected files`,
    `${transitions.size} unique scope transitions`,
    "",
  ];

  for (const { file, missing } of results) {
    if (missing !== undefined) {
      lines.push(`${file}: ${missing}`);
    }
  }

  let index = 0;

  for (const group of transitions.values()) {
    const { before, after } = group[0].delta;
    const affectedFiles = new Set(group.map(({ file }) => file));

    lines.push(
      `Transition ${++index}`,
      `  ${group.length} occurrences across ${affectedFiles.size} files`,
      `- ${before.join(" ") || "(none)"}`,
      `+ ${after.join(" ") || "(none)"}`,
      ""
    );

    const contexts = groupBy(group, ({ delta }) =>
      JSON.stringify([delta.prefix, delta.suffix])
    );

    for (const context of contexts.values()) {
      const { prefix, suffix } = context[0].delta;

      lines.push(
        `  Context (${context.length} occurrences):`,
        `    Prefix: ${prefix.join(" ") || "(none)"}`,
        `    Suffix: ${suffix.join(" ") || "(none)"}`,
        "    Examples:"
      );

      for (const { file, line, text } of context.slice(0, 3)) {
        lines.push(`      ${file}:${line}  ${text}`);
      }

      if (context.length > 3) {
        lines.push(`      ... ${context.length - 3} more`);
      }

      lines.push("");
    }
  }

  return lines.join("\n");
}

async function main(): Promise<void> {
  const { ref, maxEntries, summaryFile } = parseArguments(process.argv.slice(2));
  const { sha, label } = commitToCompare(ref);
  const onigLib = loadOniguruma();
  const base = sideOf(sha, grammarsAt(sha), onigLib);
  const head = sideOf("this tree", readGrammars("."), onigLib);
  const results: FileResult[] = [];
  for (const file of testFiles()) {
    results.push(await compareFile(file, base, head));
  }
  console.log(`Scopes that differ from ${label} (${sha}) to this tree`);
  print(results, maxEntries);

  if (summaryFile !== undefined) {
    fs.writeFileSync(summaryFile, summarize(results), "utf8");
  }
}

main().catch((error: Error) => {
  console.error(error.message);
  process.exitCode = 1;
});
