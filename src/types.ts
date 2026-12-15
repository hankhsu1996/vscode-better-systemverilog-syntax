// A grammar as the build writes it out and TextMate reads it
export interface TmLanguage {
  name: string;
  scopeName: string;
  // Rules TextMate tries wherever the scopes around a position match the
  // selector that keys them, however deep that position is
  injections?: Record<string, TmLanguagePattern>;
  patterns: TmLanguagePattern[];
  repository: Record<string, TmLanguagePattern>;
}

// A grammar as it is written in the YAML. The variables are its lexical level,
// and an entry of its repository may hold a regex production as `regex`. A
// production is written ${name} in the regexes that contain it, since a regex
// cannot include a rule. An entry holds only the regex, or the regex beside a
// rule for where the production stands alone. The build expands the variables
// and the productions into the regexes and leaves both out of what it writes.
//
// Every production of Annex A has an entry, in the order the standard defines
// them. Where it has no rule of its own, its entry is a production record,
// which the build also leaves out.
export interface TmLanguageSource {
  name: string;
  scopeName: string;
  variables?: Record<string, string>;
  injections?: Record<string, TmLanguagePattern>;
  patterns: TmLanguagePattern[];
  repository: Record<string, SourceEntry>;
}

export type SourceEntry = (TmLanguagePattern | Record<never, never>) & {
  regex?: string;
  readBy?: string;
  fragmentOf?: string;
  unread?: number;
};

// What becomes of a production that has no rule of its own. readBy names an
// entry whose rule reads the production wherever it stands, so an include of
// the production includes that entry. fragmentOf names an entry whose rule
// reads it only together with the text around it, so nothing can include it
// alone.
// unread names the issue that tracks a production nothing reads yet.
export type ProductionRecord = { readBy: string } | { fragmentOf: string } | { unread: number };

// What one entry of the YAML holds. That is a rule, a regex production, or
// both, or else a production record.
export type EntryParts =
  | { rule: TmLanguagePattern; regex?: string; record?: undefined }
  | { rule?: undefined; regex: string; record?: undefined }
  | { rule?: undefined; regex?: undefined; record: ProductionRecord };

const recordKeys = ["readBy", "fragmentOf", "unread"] as const;

export function partsOf(entry: SourceEntry): EntryParts {
  const { regex, readBy, fragmentOf, unread, ...rest } = entry;
  const records = recordKeys.filter((key) => entry[key] !== undefined);
  if (records.length === 0) {
    // What is left is a rule, whatever its keys, and checkStructure says what
    // is wrong with one TextMate cannot read
    return regex !== undefined && Object.keys(rest).length === 0 ? { regex } : { rule: rest as TmLanguagePattern, regex };
  }
  if (records.length > 1) {
    throw new Error(`holds ${records.join(" and ")}; a production is read in one way`);
  }
  if (regex !== undefined || Object.keys(rest).length > 0) {
    throw new Error(`holds ${records[0]} beside a rule or a regex; a record stands alone in its entry`);
  }
  if (readBy !== undefined) return { record: { readBy } };
  if (fragmentOf !== undefined) return { record: { fragmentOf } };
  if (unread !== undefined && Number.isInteger(unread) && unread > 0) return { record: { unread } };
  throw new Error(`has unread: ${unread}, which should be the number of the issue that tracks it`);
}

// Build-only hint (stripped before output) saying what kind of text a region
// holds, which decides the global rules IncludePrependVisitor injects into it.
// Defaults to "code" when absent.
//   code        - real code: comments, directives, and git markers may appear
//   macroText   - the text of a text macro (22.5.1): code, and every region
//                 opened in it also ends where it ends
//   literal     - pure text (ordinary strings, comments, file paths): inject
//                 nothing
//   macroString - the `define `"..."` construct, where macros do expand
//   firstTokenInChild - code whose first token starts a child region, where a
//                 text macro usage may stand for that token: the region reads
//                 one only where it lists text-macro-usage, after that child
// See src/includePrepend.ts.
//
// The tuple is the single source of truth; the union is derived from it so the
// two never drift, and isContextKind validates the raw string parsed from YAML.
export const CONTEXT_KINDS = ["code", "macroText", "literal", "macroString", "firstTokenInChild"] as const;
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
// "#name", or another grammar whole, by that grammar's scope name. This gives
// the name of the entry, or undefined for a grammar.
export function repositoryKeyOf(include: string): string | undefined {
  return include.startsWith("#") ? include.substring(1) : undefined;
}

export interface TmLanguageVisitor {
  visitBeginEnd(node: TmLanguagePatternBeginEnd): void;
  visitMatch(node: TmLanguagePatternMatch): void;
  visitPatterns(node: TmLanguagePatternPatterns): void;
  visitInclude(node: TmLanguagePatternInclude): void;
}
