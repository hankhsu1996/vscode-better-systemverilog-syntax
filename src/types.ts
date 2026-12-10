// A grammar as the build writes it out and TextMate reads it
export interface TmLanguage {
  name: string;
  scopeName: string;
  patterns: TmLanguagePattern[];
  repository: Record<string, TmLanguagePattern>;
}

// A grammar as it is written in the YAML. The variables are its lexical level,
// and an entry of its repository may hold a regex production as `regex`. A
// production is written ${name} in the regexes that contain it, since a regex
// cannot include a rule. An entry holds only the regex, or the regex beside a
// rule for where the production stands alone. The build expands the variables
// and the productions into the regexes and leaves both out of what it writes.
export interface TmLanguageSource {
  name: string;
  scopeName: string;
  variables?: Record<string, string>;
  patterns: TmLanguagePattern[];
  repository: Record<string, (TmLanguagePattern & { regex?: string }) | { regex: string }>;
}

// Build-only hint (stripped before output) telling IncludePrependVisitor which
// global rules to inject into a region. Defaults to "code" when absent.
//   code        - real code: comments, directives, and git markers may appear
//   literal     - pure text (ordinary strings, comments, file paths): inject
//                 nothing
//   macroString - the `define `"..."` construct, where macros do expand
// See src/includePrepend.ts.
//
// The tuple is the single source of truth; the union is derived from it so the
// two never drift, and isContextKind validates the raw string parsed from YAML.
export const CONTEXT_KINDS = ["code", "literal", "macroString"] as const;
export type ContextKind = (typeof CONTEXT_KINDS)[number];

export function isContextKind(value: unknown): value is ContextKind {
  return (
    typeof value === "string" &&
    (CONTEXT_KINDS as readonly string[]).includes(value)
  );
}

// What a capturing group of a regex is given, by the group's number
export type TmLanguageCapture = {
  name?: string;
  contentName?: string;
  patterns?: TmLanguagePattern[];
};

export type TmLanguageCaptures = Record<string, TmLanguageCapture>;

export type TmLanguagePatternBeginEnd = {
  name?: string;
  contentName?: string;
  contextKind?: ContextKind;
  begin: string;
  end: string;
  beginCaptures?: TmLanguageCaptures;
  endCaptures?: TmLanguageCaptures;
  patterns?: TmLanguagePattern[];
  applyEndPatternLast?: boolean;
};

export type TmLanguagePatternMatch = {
  name?: string;
  match: string;
  captures?: TmLanguageCaptures;
};

export type TmLanguagePatternPatterns = {
  patterns: TmLanguagePattern[];
};

export type TmLanguagePatternInclude = {
  include: string;
};

export type TmLanguagePattern =
  | TmLanguagePatternBeginEnd
  | TmLanguagePatternMatch
  | TmLanguagePatternPatterns
  | TmLanguagePatternInclude;

export type PatternKind = "match" | "beginEnd" | "patterns" | "include";

// Each kind of rule whose key a pattern holds, as TextMate tells them, by a key
// that is present and not empty. A list of patterns is a kind only where there
// is no begin, since a region holds its own list.
export function kindsOf(pattern: TmLanguagePattern): PatternKind[] {
  const holds = (key: string): boolean => Boolean((pattern as Record<string, unknown>)[key]);
  const kinds: PatternKind[] = [];
  if (holds("match")) kinds.push("match");
  if (holds("begin")) kinds.push("beginEnd");
  if (holds("patterns") && !holds("begin")) kinds.push("patterns");
  if (holds("include")) kinds.push("include");
  return kinds;
}

// The kind of rule a pattern is. A pattern with the keys of two kinds is none,
// since TextMate reads one or the other by where the pattern is written. In a
// list it reads an include first, and elsewhere a match. A begin with no end
// is none either.
export function kindOf(pattern: TmLanguagePattern): PatternKind | undefined {
  const kinds = kindsOf(pattern);
  if (kinds.length !== 1) return undefined;
  return kinds[0] !== "beginEnd" || "end" in pattern ? kinds[0] : undefined;
}

export function isPatternBeginEnd(
  pattern: TmLanguagePattern
): pattern is TmLanguagePatternBeginEnd {
  return kindOf(pattern) === "beginEnd";
}

export function isPatternMatch(
  pattern: TmLanguagePattern
): pattern is TmLanguagePatternMatch {
  return kindOf(pattern) === "match";
}

export function isPatternPatterns(
  pattern: TmLanguagePattern
): pattern is TmLanguagePatternPatterns {
  return kindOf(pattern) === "patterns";
}

export function isPatternInclude(
  pattern: TmLanguagePattern
): pattern is TmLanguagePatternInclude {
  return kindOf(pattern) === "include";
}

// An include names either an entry of its own grammar's repository, written
// "#name", or another grammar whole, by that grammar's scope name.
export function isRepositoryInclude(include: string): boolean {
  return include.startsWith("#");
}

export interface TmLanguageVisitor {
  visitBeginEnd(node: TmLanguagePatternBeginEnd): void;
  visitMatch(node: TmLanguagePatternMatch): void;
  visitPatterns(node: TmLanguagePatternPatterns): void;
  visitInclude(node: TmLanguagePatternInclude): void;
}
