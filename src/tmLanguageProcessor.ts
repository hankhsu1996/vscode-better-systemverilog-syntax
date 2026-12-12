import {
  IncludeFrequencyCounter,
  PatternRenamer,
  generateName,
} from "./minify";
import { IncludePrependVisitor } from "./includePrepend";
import {
  InterpolationVisitor,
  expandProductions,
  expandVariables,
  interpolate,
} from "./interpolation";
import { checkRulesReadOneToken } from "./oneTokenChecker";
import {
  ExpandedPatternChecker,
  IncludeResolutionChecker,
  PatternChecker,
} from "./checker";
import { endRegionsWithTheirMacroText } from "./macroText";
import { includeReaders } from "./recordIncludes";
import { removeRedundantRules } from "./redundantRules";
import { checkRegionEnds } from "./regionEndChecker";
import { checkStructure } from "./structureChecker";
import { endRegionsAtUnreadKeywords } from "./unreadKeywordEnds";
import { forEachPattern, pathsOf, placed, visitPattern } from "./walk";
import { TmLanguage, TmLanguagePattern, TmLanguageSource, TmLanguageVisitor, isPatternBeginEnd, partsOf } from "./types";

// The keys a grammar's YAML holds at its top level
const sourceKeys = ["name", "scopeName", "variables", "injections", "patterns", "repository"];

// A grammar's YAML taken apart into the grammar written out and what the
// build expands into its regexes. The production records are left out of the
// grammar.
interface SplitSource {
  tmLanguage: TmLanguage;
  variables: Record<string, string>;
  regexProductions: Record<string, string>;
  // The entry that reads each production recorded as readBy
  readers: Map<string, string>;
  // Why nothing can include each entry that holds no rule and is not readBy
  notIncludable: Map<string, string>;
}

// The build changes the grammar it writes in place, so it takes its own copy
// and leaves the source as written for checkProductions
function split(written: TmLanguageSource): SplitSource {
  const source = structuredClone(written);
  const unknown = Object.keys(source).filter((key) => !sourceKeys.includes(key));
  if (unknown.length > 0) {
    throw new Error(`the top-level key ${unknown.join(", ")} is not one of ${sourceKeys.join(", ")}`);
  }
  const variables = source.variables ?? {};
  const regexProductions: Record<string, string> = {};
  const repository: Record<string, TmLanguagePattern> = {};
  const readers = new Map<string, string>();
  const notIncludable = new Map<string, string>();
  // The entry each record names, which has to hold a rule
  const named = new Map<string, string>();
  for (const [key, entry] of Object.entries(source.repository)) {
    const { rule, regex, record } = placed(`repository.${key}`, () => partsOf(entry));
    if (regex !== undefined) {
      if (key in variables) {
        throw new Error(`${key} is both a variable and a regex production`);
      }
      regexProductions[key] = regex;
    }
    if (rule !== undefined) {
      repository[key] = rule;
    } else if (record === undefined) {
      notIncludable.set(key, `holds only a regex production, which a regex contains as \${${key}} and nothing includes`);
    } else if ("readBy" in record) {
      readers.set(key, record.readBy);
      named.set(key, record.readBy);
    } else if ("fragmentOf" in record) {
      notIncludable.set(key, `records a fragment of #${record.fragmentOf}, which has no rule of its own`);
      named.set(key, record.fragmentOf);
    } else {
      notIncludable.set(key, `records a production nothing reads yet, issue #${record.unread}`);
    }
  }
  for (const [key, entry] of named) {
    if (!(entry in repository)) {
      throw new Error(`repository.${key} names ${entry}, which is no entry of this grammar that holds a rule`);
    }
  }
  const { name, scopeName, injections, patterns } = source;
  return {
    tmLanguage: { name, scopeName, injections, patterns, repository },
    variables,
    regexProductions,
    readers,
    notIncludable,
  };
}

export class TmLanguageProcessor {
  // The grammar this writes out, without the variables, regex productions and
  // production records
  public readonly tmLanguage: TmLanguage;
  // Where the author wrote each pattern, taken before the build changes it. A
  // copy the build makes is placed where the rule it copies is written.
  public readonly paths: Map<TmLanguagePattern, string>;
  private variables: Record<string, string>;
  private regexProductions: Record<string, string>;
  private readers: Map<string, string>;
  private notIncludable: Map<string, string>;

  constructor(
    source: TmLanguageSource,
    private scopeNames: ReadonlySet<string>,
    private file: string
  ) {
    const { tmLanguage, variables, regexProductions, readers, notIncludable } = placed(file, () => split(source));
    this.tmLanguage = tmLanguage;
    this.variables = variables;
    this.regexProductions = regexProductions;
    this.readers = readers;
    this.notIncludable = notIncludable;
    this.paths = pathsOf(tmLanguage);
  }

  // Checks the grammar and expands it into rules TextMate reads, with the lists
  // and the repository names as written. A problem it finds names the file.
  public process(): void {
    placed(this.file, () => {
      const names = new Set([...Object.keys(this.variables), ...Object.keys(this.regexProductions)]);
      const used = new Set<string>();
      const symbolTable = expandProductions(
        this.regexProductions,
        expandVariables(this.variables, names, used),
        names,
        used
      );
      this.apply(new PatternChecker(this.regexProductions));
      // A grammar without the keywords of Annex B counts every word spelled
      // out letter by letter as a keyword
      const keywords = symbolTable.keywords === undefined ? undefined : new RegExp(`^(?:${symbolTable.keywords})$`);
      checkRulesReadOneToken(
        this.tmLanguage,
        this.paths,
        (regex) => interpolate(regex, symbolTable, names, new Set()),
        (word) => keywords?.test(word) ?? true
      );
      this.apply(new InterpolationVisitor(symbolTable, names, used));
      this.apply(new ExpandedPatternChecker());
      checkRegionEnds(this.tmLanguage, this.paths);
      this.apply(new IncludePrependVisitor());
      includeReaders(this.tmLanguage, this.readers);
      this.apply(
        new IncludeResolutionChecker(new Set(Object.keys(this.tmLanguage.repository)), this.notIncludable, this.scopeNames)
      );
      // A grammar without the keywords of Annex B has no item that starts with one
      if (symbolTable.keywords !== undefined) {
        endRegionsAtUnreadKeywords(
          this.tmLanguage,
          this.paths,
          symbolTable.keywords,
          symbolTable.startOfIdentifier,
          symbolTable.endOfIdentifier
        );
      }
      endRegionsWithTheirMacroText(this.tmLanguage, this.paths);
      // contextKind is the build's alone, and TextMate is never given it
      forEachPattern(this.tmLanguage, (pattern) => {
        if (isPatternBeginEnd(pattern)) delete pattern.contextKind;
      });
      checkStructure(this.tmLanguage, this.paths);
      // Last, since a pattern of no kind is never interpolated, and what is
      // wrong with it says more than the definitions it leaves unused
      checkEveryDefinitionUsed(symbolTable, used);
    });
  }

  // Writes each list of rules out with every regex once. A rule no list keeps
  // is gone after this, so what reports on the rules as written reads them
  // first.
  public removeRedundantRules(): void {
    removeRedundantRules(this.tmLanguage);
  }

  // A problem the visitor finds is placed where the author wrote the pattern
  private apply(visitor: TmLanguageVisitor): void {
    forEachPattern(this.tmLanguage, (pattern, path) =>
      placed(this.paths.get(pattern) ?? path, () => visitPattern(pattern, visitor))
    );
  }

  // Renames each repository entry to a short name, the most included first.
  // An include reaches every entry left, so each one gets a name.
  public minify(): void {
    const includeFrequencyCounter = new IncludeFrequencyCounter();
    this.apply(includeFrequencyCounter);
    const newNames = Object.fromEntries(
      includeFrequencyCounter
        .getSortedIncludeKeys()
        .map((key, index) => [key, generateName(index)])
    );
    this.tmLanguage.repository = Object.fromEntries(
      Object.entries(this.tmLanguage.repository).map(([key, value]) => [
        newNames[key],
        value,
      ])
    );
    this.apply(new PatternRenamer(newNames));
  }
}

// A definition nothing uses is never part of any regex
function checkEveryDefinitionUsed(symbolTable: Record<string, string>, used: ReadonlySet<string>): void {
  const unused = Object.keys(symbolTable).filter((name) => !used.has(name));
  if (unused.length > 0) {
    throw new Error(`nothing uses ${unused.join(", ")}; delete what is unused`);
  }
}
