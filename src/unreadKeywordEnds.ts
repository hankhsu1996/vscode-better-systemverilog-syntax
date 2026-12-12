import { Match, firstMatch, withScanner } from "./oniguruma";
import { RegexNode, forEachNode, isLookahead, isLookbehind, parseRegex, spelledOutWords } from "./regexTree";
import { asTriedOnALaterLine } from "./regionEndChecker";
import {
  TmLanguage,
  TmLanguagePattern,
  TmLanguagePatternBeginEnd,
  isPatternBeginEnd,
  isPatternInclude,
  isPatternMatch,
  repositoryKeyOf,
} from "./types";
import { PatternPaths, forEachPattern } from "./walk";

// A region that holds part of one item, such as a declaration, a directive, a
// statement, the right side of "=" or a parenthesis, holds no semicolon. It
// either ends before one, and the region around it reads it, or holds no rule
// that reads one. Code left unfinished while it is typed, without the
// semicolon or the closing parenthesis, would let the region take in the
// items after it. The next item starts with a keyword or with a name, and a
// name is no different from what the region holds, so the region also ends
// before each keyword that none of its rules reads.
//
// A rule reads one token and looks no further than the character after it
// (see oneTokenChecker), as in const'(x), where const is a cast only before
// the "'". So whether a rule reads a keyword is known from the keyword and
// that character, which ends the name or the line. So each region of code
// that holds part of one item also ends before every keyword of Annex B that
// no rule it tries matches. Its own end keeps its place before its rules. A
// region that reads a semicolon, by its end or by a rule, holds a statement
// or a list of items, so it is left alone, as are strings and comments. An
// injection is not counted, since TextMate tries it after the region's end.
//
// A region that opens before a token without reading it, such as one that
// holds a constant expression from its first token, reads a keyword only
// where its own rules do. It does not open before a keyword they do not read,
// since it would end there as it opened, again and again, which TextMate
// stops by giving up the rest of the line.
//
// `paths` places each rule where the author wrote it. `keywords` is the regex
// of the keywords and directives, and `startOfIdentifier` and
// `endOfIdentifier` the lookarounds for where a name starts and ends. Runs
// once includes name their readers, and once Oniguruma is loaded.
export function endRegionsAtUnreadKeywords(
  tmLanguage: TmLanguage,
  paths: PatternPaths,
  keywords: string,
  startOfIdentifier: string,
  endOfIdentifier: string
): void {
  const words = keywordsSpelledIn(keywords);
  // What each region's rules read. A region being read reads nothing inside
  // itself.
  const readByRegion = new Map<TmLanguagePatternBeginEnd, Read>();
  const readBy = (region: TmLanguagePatternBeginEnd): Read => {
    const known = readByRegion.get(region);
    if (known !== undefined) return known;
    readByRegion.set(region, { keywords: new Set(), semicolon: false, asAName: new Map() });
    const tried = rulesTried(tmLanguage, region.patterns ?? [], new Set());
    const read: Read = { keywords: new Set(), semicolon: false, asAName: new Map() };
    // A rule that also reads the keyword with a name character added reads it
    // as a name, which a keyword never is (Annex B), unless the rule spells the
    // keyword out, as it does a method named like one, such as and()
    const readsAt = (match: (line: string) => Match | undefined, word: string, next: string): boolean => {
      const found = match(`${word}${next}`);
      if (found?.start !== 0) return false;
      const { regex, rule } = tried[found.index];
      if (found.end === 0 && isPatternBeginEnd(rule)) return readBy(rule).keywords.has(word);
      if (firstMatch(regex, `${word}_${next}`)?.start !== 0 || wordsSpelledOutIn(regex).has(word)) return true;
      const at = paths.get(rule) ?? regex;
      read.asAName.set(at, (read.asAName.get(at) ?? new Set()).add(word));
      return false;
    };
    if (tried.length > 0) {
      withScanner(
        tried.map(({ regex }) => regex),
        (match) => {
          for (const word of words) {
            if (afterAKeyword.some((next) => readsAt(match, word, next))) read.keywords.add(word);
          }
          const found = match(";");
          if (found?.start === 0) {
            const { rule } = tried[found.index];
            read.semicolon = found.end > 0 || !isPatternBeginEnd(rule) || readBy(rule).semicolon;
          }
        }
      );
    }
    readByRegion.set(region, read);
    return read;
  };

  // Every region is read before any regex changes, so each is read as written
  const changes: (() => void)[] = [];
  // The rules that read a keyword as a name in a region that ends at one, with
  // the keywords
  const readAsAName = new Map<string, Set<string>>();
  forEachPattern(tmLanguage, (pattern) => {
    if (!isPatternBeginEnd(pattern)) return;
    if (pattern.contextKind === "literal" || pattern.contextKind === "macroString") return;
    const end = asTriedOnALaterLine(pattern.end);
    const read = readBy(pattern);
    if (!holdsPartOfOneItem(end, read)) return;
    for (const [at, asAName] of read.asAName) {
      readAsAName.set(at, new Set([...(readAsAName.get(at) ?? []), ...asAName]));
    }
    const notRead = words.filter((word) => !read.keywords.has(word));
    if (notRead.length === 0) return;
    // An end that reads the keyword itself closes the region there
    const opensBefore = withScanner([asTriedOnALaterLine(pattern.begin)], (opening) =>
      notRead.filter((word) => {
        const opened = opening(word);
        return opened?.start === 0 && opened.end === 0 && firstMatch(end, word)?.start !== 0;
      })
    );
    const unless = (list: string[]): string => `(?!${startOfIdentifier}(?:${list.join("|")})${endOfIdentifier})`;
    changes.push(() => {
      if (opensBefore.length > 0) pattern.begin = `${unless(opensBefore)}${pattern.begin}`;
      // Tried at every position of a line, so it first tests that a name
      // starts there, which fails fast inside one
      const readHere = words.filter((word) => read.keywords.has(word));
      const notReadHere = readHere.length === 0 ? "" : `(?!(?:${readHere.join("|")})${endOfIdentifier})`;
      pattern.end = `${pattern.end}|(?=${startOfIdentifier}(?!\`)${notReadHere}(?:${keywords})${endOfIdentifier})`;
    });
  });
  if (readAsAName.size > 0) {
    const problems = [...readAsAName].map(
      ([at, read]) =>
        `  ${at} reads ${[...read].slice(0, 3).join(", ")} and other keywords as a name; read it with identifierNotKeyword`
    );
    throw new Error(`\n${problems.join("\n")}`);
  }
  for (const change of changes) change();
}

// What may stand right after a keyword, the end of the line or a character
// that no name holds (5.6)
const afterAKeyword = [
  "",
  ...Array.from({ length: 0x7f - 0x21 }, (_, index) => String.fromCodePoint(0x21 + index)).filter(
    (character) => !/[\w$]/.test(character)
  ),
];

// What the rules of a region read: the keywords, whether a semicolon, and the
// keywords each rule reads as a name, by where the rule is written
interface Read {
  keywords: Set<string>;
  semicolon: boolean;
  asAName: Map<string, Set<string>>;
}

// Whether a region, at a semicolon, ends before it, or neither ends there nor
// reads it with a rule. A region that ends with its line, such as a directive,
// takes in no item of the next line, and is left out.
function holdsPartOfOneItem(end: string, read: Read): boolean {
  if (firstMatch(end, "")?.start === 0) return false;
  const atEnd = firstMatch(end, ";");
  if (atEnd?.start === 0) return atEnd.end === 0;
  return !read.semicolon;
}

interface Tried {
  regex: string;
  rule: TmLanguagePattern;
}

// The rules TextMate tries at a position of a region, with the regex of each,
// the rules of each include spread out in place, as it tries them on a line
// after the region's begin. An include of another grammar reads no keyword of
// this one.
function rulesTried(tmLanguage: TmLanguage, list: TmLanguagePattern[], reached: Set<TmLanguagePattern>): Tried[] {
  return list.flatMap((pattern) => {
    if (reached.has(pattern)) return [];
    reached.add(pattern);
    if (isPatternMatch(pattern)) return [{ regex: asTriedOnALaterLine(pattern.match), rule: pattern }];
    if (isPatternBeginEnd(pattern)) return [{ regex: asTriedOnALaterLine(pattern.begin), rule: pattern }];
    if (isPatternInclude(pattern)) {
      const key = repositoryKeyOf(pattern.include);
      const rule = key === undefined ? undefined : tmLanguage.repository[key];
      return rule === undefined ? [] : rulesTried(tmLanguage, [rule], reached);
    }
    return rulesTried(tmLanguage, pattern.patterns, reached);
  });
}

// The words a regex spells out letter by letter, each as an alternative of its
// own, outside any lookaround
function wordsSpelledOutIn(regex: string): Set<string> {
  const words = new Set<string>();
  const addSpelledOut = (alternatives: RegexNode[][]): void => {
    for (const alternative of alternatives) {
      const letters = alternative.map((part) => (part.kind === "character" && /^\w$/.test(part.source) ? part.source : ""));
      if (alternative.length > 0 && letters.every(Boolean)) words.add(letters.join(""));
    }
  };
  const alternatives = parseRegex(regex);
  addSpelledOut(alternatives);
  forEachNode(alternatives, (node, holders) => {
    if (node.kind === "group" && ![node, ...holders].some((group) => isLookahead(group) || isLookbehind(group))) {
      addSpelledOut(node.alternatives);
    }
  });
  return words;
}

// The words a keywords regex spells out. A compiler directive in it starts
// with a backtick, and its name alone is no keyword.
function keywordsSpelledIn(keywords: string): string[] {
  const words = parseRegex(keywords)
    .filter(([first]) => first?.kind !== "character" || first.source !== "`")
    .flatMap((alternative) => alternative.flatMap(spelledOutWords));
  if (words.length === 0) {
    throw new Error(`the keywords regex spells out no keyword: ${keywords}`);
  }
  return words;
}
