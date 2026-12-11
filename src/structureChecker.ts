import {
  PatternKind,
  TmLanguage,
  TmLanguagePattern,
  TmLanguagePatternInclude,
  isPatternInclude,
  kindOf,
  kindsOf,
  repositoryKeyOf,
} from "./types";
import { PatternPaths, forEachPattern, forEachPatternIn, regexesOf } from "./walk";

// Checks that every piece of a grammar can take effect. TextMate ignores, with
// no error anywhere, a key it does not read, a repository entry no include
// reaches, and the second of two identical includes in one list. Runs once the
// global includes are prepended and every include is known to resolve, so it
// judges the grammar as it is written out, and places each problem where the
// author wrote it.
//
// An include whose rules an earlier include of the list reaches only through
// other includes is allowed. It states what the construct reads, and keeps
// reading it if the earlier include changes.

// The keys TextMate reads on each kind of pattern, less three this build does
// not handle. They are `while`, a rule's own `repository`, and the `captures`
// a begin/end rule may give both of its ends.
const keysOf: Record<PatternKind, string[]> = {
  match: ["name", "match", "captures"],
  beginEnd: [
    "name",
    "contentName",
    "begin",
    "end",
    "beginCaptures",
    "endCaptures",
    "patterns",
    "applyEndPatternLast",
  ],
  patterns: ["patterns"],
  include: ["include"],
};
const captureKeys = ["name", "contentName", "patterns"];

export function checkStructure(tmLanguage: TmLanguage, paths: PatternPaths): void {
  const problems = repeatedIncludes(tmLanguage.patterns, paths);
  forEachPattern(tmLanguage, (pattern, path) => {
    problems.push(...problemsOf(pattern, paths.get(pattern) ?? path, paths));
  });
  for (const key of unreachedEntries(tmLanguage)) {
    problems.push(
      `repository.${key} is included from nowhere the injections or the top-level patterns reach; include it where it is used, or delete it`
    );
  }
  if (problems.length > 0) {
    throw new Error(`\n${problems.map((problem) => `  ${problem}`).join("\n")}`);
  }
}

function problemsOf(pattern: TmLanguagePattern, at: string, paths: PatternPaths): string[] {
  const kind = kindOf(pattern);
  if (kind === undefined) {
    return [`${at} ${withoutKind(pattern)}`];
  }
  const problems = unreadKeys(pattern, keysOf[kind], at);
  for (const { capturesKey, captures } of regexesOf(pattern)) {
    for (const [group, capture] of Object.entries(captures ?? {})) {
      problems.push(...unreadKeys(capture, captureKeys, `${at}.${capturesKey}.${group}`));
      problems.push(...repeatedIncludes(capture.patterns ?? [], paths));
    }
  }
  if ("patterns" in pattern) {
    problems.push(...repeatedIncludes(pattern.patterns ?? [], paths));
  }
  return problems;
}

// Why a pattern is no kind of rule
function withoutKind(pattern: TmLanguagePattern): string {
  const kinds = kindsOf(pattern);
  if (kinds.length > 1) {
    return `holds the keys of more than one kind of rule (${kinds.join(", ")}), and TextMate reads one or another by where the pattern is written`;
  }
  if (kinds.length === 1) {
    return "while" in pattern
      ? "has a begin and a while, and the build supports only an end after a begin"
      : "has a begin and no end";
  }
  return "has no match, begin, include or patterns, so TextMate never tries it";
}

function unreadKeys(object: object, known: string[], at: string): string[] {
  return Object.keys(object)
    .filter((key) => !known.includes(key))
    .map((key) => `${at} has the key "${key}", which is not one of ${known.join(", ")}`);
}

// The first of two identical includes in one list always wins. The build
// prepends its global includes to every region, so an author's copy of one
// has no place in the YAML to point at as the first.
function repeatedIncludes(list: TmLanguagePattern[], paths: PatternPaths): string[] {
  const first = new Map<string, TmLanguagePattern>();
  const problems: string[] = [];
  for (const pattern of list) {
    if (!isPatternInclude(pattern)) continue;
    const earlier = first.get(pattern.include);
    if (earlier === undefined) {
      first.set(pattern.include, pattern);
      continue;
    }
    const where = paths.get(earlier);
    problems.push(
      where === undefined
        ? `${paths.get(pattern)} includes ${pattern.include}, which the build already includes in this region`
        : `${paths.get(pattern)} includes ${pattern.include} again; ${where} already does`
    );
  }
  return problems;
}

// The repository entries no include reaches from the injections or the
// top-level patterns
export function unreachedEntries(tmLanguage: TmLanguage): string[] {
  const reached = new Set<string>();
  const reach = (pattern: TmLanguagePattern, path: string): void =>
    forEachPatternIn(pattern, path, (inner) => {
      // An include beside another kind's keys is reported as that, not as the
      // entry it names going unreached
      if (!kindsOf(inner).includes("include")) return;
      const { include } = inner as TmLanguagePatternInclude;
      const key = repositoryKeyOf(include);
      if (key === undefined || reached.has(key)) return;
      reached.add(key);
      reach(tmLanguage.repository[key], `repository.${key}`);
    });
  for (const [selector, pattern] of Object.entries(tmLanguage.injections ?? {})) {
    reach(pattern, `injections["${selector}"]`);
  }
  tmLanguage.patterns.forEach((pattern, index) => reach(pattern, `patterns[${index}]`));
  return Object.keys(tmLanguage.repository).filter((key) => !reached.has(key));
}
