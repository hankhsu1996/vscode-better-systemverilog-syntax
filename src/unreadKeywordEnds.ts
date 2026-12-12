import { firstMatch, withScanner } from "./oniguruma";
import { parseRegex, spelledOutWords } from "./regexTree";
import { asTriedOnALaterLine } from "./regionEndChecker";
import { TmLanguage, TmLanguagePattern, isPatternBeginEnd, isPatternInclude, isPatternMatch, repositoryKeyOf } from "./types";
import { forEachPattern } from "./walk";

// A region that ends before a semicolon holds a declaration, a directive, a
// statement or the right side of "=", and the region around it reads the
// semicolon. Code left without the semicolon while it is typed would let the
// region take in the items after it. The next item starts with a keyword or
// with a name, and a name is no different from what the region holds, so the
// region also ends before each keyword that none of its rules reads.
//
// A rule reads one token and looks no further (see oneTokenChecker), so
// whether a rule reads a keyword is known from the keyword alone. So each
// region whose end matches before a semicolon, and reads none of it, also
// ends before every keyword of Annex B that no rule it tries matches. Its own
// end keeps its place before its rules. A region that reads its own semicolon
// holds a statement and ends past it, so it is left alone. An injection is
// not counted, since TextMate tries it after the region's end.
//
// `keywords` is the regex of the keywords and directives, and
// `startOfIdentifier` and `endOfIdentifier` the lookarounds for where a name
// starts and ends. Runs once includes name their readers, and once Oniguruma
// is loaded.
export function endRegionsAtUnreadKeywords(
  tmLanguage: TmLanguage,
  keywords: string,
  startOfIdentifier: string,
  endOfIdentifier: string
): void {
  const words = keywordsSpelledIn(keywords);
  forEachPattern(tmLanguage, (pattern) => {
    if (!isPatternBeginEnd(pattern)) return;
    const beforeSemicolon = firstMatch(asTriedOnALaterLine(pattern.end), ";");
    if (beforeSemicolon?.start !== 0 || beforeSemicolon.end !== 0) return;
    const regexes = regexesTried(tmLanguage, pattern.patterns ?? [], new Set());
    const readByRules =
      regexes.length === 0 ? [] : withScanner(regexes, (match) => words.filter((word) => match(word)?.start === 0));
    // A region that opens before a keyword it then ends at would open and end
    // there again and again, which TextMate stops by giving up the rest of the
    // line, so it holds such a keyword as before
    const read = withScanner([asTriedOnALaterLine(pattern.begin)], (opening) =>
      words.filter((word) => {
        const opened = opening(word);
        return readByRules.includes(word) || (opened?.start === 0 && opened.end === 0);
      })
    );
    if (read.length === words.length) return;
    // Tried at every position of a line, so it first tests that a name starts
    // there, which fails fast inside one
    const notRead = read.length === 0 ? "" : `(?!(?:${read.join("|")})${endOfIdentifier})`;
    pattern.end = `${pattern.end}|(?=${startOfIdentifier}(?!\`)${notRead}(?:${keywords})${endOfIdentifier})`;
  });
}

// The regexes TextMate tries at a position of a region, the rules of each
// include spread out in place, as it tries them on a line after the region's
// begin. An include of another grammar reads no keyword of this one.
function regexesTried(tmLanguage: TmLanguage, list: TmLanguagePattern[], reached: Set<TmLanguagePattern>): string[] {
  return list.flatMap((pattern) => {
    if (reached.has(pattern)) return [];
    reached.add(pattern);
    if (isPatternMatch(pattern)) return [asTriedOnALaterLine(pattern.match)];
    if (isPatternBeginEnd(pattern)) return [asTriedOnALaterLine(pattern.begin)];
    if (isPatternInclude(pattern)) {
      const key = repositoryKeyOf(pattern.include);
      const rule = key === undefined ? undefined : tmLanguage.repository[key];
      return rule === undefined ? [] : regexesTried(tmLanguage, [rule], reached);
    }
    return regexesTried(tmLanguage, pattern.patterns, reached);
  });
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
