import {
  TmLanguage,
  TmLanguageCaptures,
  TmLanguagePattern,
  TmLanguageVisitor,
  isPatternBeginEnd,
  isPatternInclude,
  isPatternMatch,
  isPatternPatterns,
} from "./types";

// Runs work, and names the place in any problem it finds
export function placed<T>(place: string, work: () => T): T {
  try {
    return work();
  } catch (error) {
    throw new Error(`${place}: ${(error as Error).message}`);
  }
}

// Calls the visitor's method for the kind of pattern this is. A pattern of no
// kind is left to checkStructure, which says what is wrong.
export function visitPattern(pattern: TmLanguagePattern, visitor: TmLanguageVisitor): void {
  if (isPatternMatch(pattern)) {
    visitor.visitMatch(pattern);
  } else if (isPatternBeginEnd(pattern)) {
    visitor.visitBeginEnd(pattern);
  } else if (isPatternPatterns(pattern)) {
    visitor.visitPatterns(pattern);
  } else if (isPatternInclude(pattern)) {
    visitor.visitInclude(pattern);
  }
}

// One regex of a pattern and the captures of its groups, each with the key
// that holds it
export interface PatternRegex {
  regexKey: "match" | "begin" | "end";
  regex: string;
  capturesKey: "captures" | "beginCaptures" | "endCaptures";
  captures: TmLanguageCaptures | undefined;
}

export function regexesOf(pattern: TmLanguagePattern): PatternRegex[] {
  if (isPatternMatch(pattern)) {
    return [{ regexKey: "match", regex: pattern.match, capturesKey: "captures", captures: pattern.captures }];
  }
  if (isPatternBeginEnd(pattern)) {
    return [
      { regexKey: "begin", regex: pattern.begin, capturesKey: "beginCaptures", captures: pattern.beginCaptures },
      { regexKey: "end", regex: pattern.end, capturesKey: "endCaptures", captures: pattern.endCaptures },
    ];
  }
  return [];
}

// Calls visit on a pattern and then on every pattern inside it, the patterns
// of its captures included, with where each is written. A pattern's list is
// read after visit returns, so a pattern that visit adds to it is visited too.
export function forEachPatternIn(
  pattern: TmLanguagePattern,
  path: string,
  visit: (pattern: TmLanguagePattern, path: string) => void
): void {
  visit(pattern, path);
  for (const { capturesKey, captures } of regexesOf(pattern)) {
    for (const [group, capture] of Object.entries(captures ?? {})) {
      capture.patterns?.forEach((inner, index) =>
        forEachPatternIn(inner, `${path}.${capturesKey}.${group}.patterns[${index}]`, visit)
      );
    }
  }
  if ("patterns" in pattern) {
    pattern.patterns?.forEach((inner, index) =>
      forEachPatternIn(inner, `${path}.patterns[${index}]`, visit)
    );
  }
}

// Calls visit on each injection of a grammar, on its top-level patterns, on
// each repository entry, and on every pattern inside them
export function forEachPattern(
  tmLanguage: TmLanguage,
  visit: (pattern: TmLanguagePattern, path: string) => void
): void {
  for (const [selector, pattern] of Object.entries(tmLanguage.injections ?? {})) {
    forEachPatternIn(pattern, `injections["${selector}"]`, visit);
  }
  tmLanguage.patterns.forEach((pattern, index) =>
    forEachPatternIn(pattern, `patterns[${index}]`, visit)
  );
  for (const [key, pattern] of Object.entries(tmLanguage.repository)) {
    forEachPatternIn(pattern, `repository.${key}`, visit);
  }
}

// Every object of a grammar that holds a list of rules: the grammar itself,
// each rule that holds patterns, and each capture
export function listHoldersOf(tmLanguage: TmLanguage): { patterns?: TmLanguagePattern[] }[] {
  const holders: { patterns?: TmLanguagePattern[] }[] = [tmLanguage];
  forEachPattern(tmLanguage, (pattern) => {
    if ("patterns" in pattern) holders.push(pattern);
    for (const { captures } of regexesOf(pattern)) holders.push(...Object.values(captures ?? {}));
  });
  return holders;
}

// Where each pattern of a grammar is written in its YAML. Taken before the
// build adds patterns to the grammar, so a problem found later is still placed
// where the author wrote it.
export type PatternPaths = ReadonlyMap<TmLanguagePattern, string>;

export function pathsOf(tmLanguage: TmLanguage): Map<TmLanguagePattern, string> {
  const paths = new Map<TmLanguagePattern, string>();
  forEachPattern(tmLanguage, (pattern, path) => paths.set(pattern, path));
  return paths;
}
