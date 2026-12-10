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
} from "./interpolation";
import {
  ExpandedPatternChecker,
  IncludeResolutionChecker,
  PatternChecker,
} from "./checker";
import { checkStructure } from "./structureChecker";
import { PatternPaths, forEachPattern, pathsOf, placed, visitPattern } from "./walk";
import { TmLanguage, TmLanguagePattern, TmLanguageSource, TmLanguageVisitor } from "./types";

// The keys a grammar's YAML holds at its top level
const sourceKeys = ["name", "scopeName", "variables", "patterns", "repository"];

// A grammar's YAML taken apart into the grammar written out and what the
// build expands into its regexes
interface SplitSource {
  tmLanguage: TmLanguage;
  variables: Record<string, string>;
  regexProductions: Record<string, string>;
}

function split(source: TmLanguageSource): SplitSource {
  const unknown = Object.keys(source).filter((key) => !sourceKeys.includes(key));
  if (unknown.length > 0) {
    throw new Error(`the top-level key ${unknown.join(", ")} is not one of ${sourceKeys.join(", ")}`);
  }
  const variables = source.variables ?? {};
  const regexProductions: Record<string, string> = {};
  const repository: Record<string, TmLanguagePattern> = {};
  for (const [key, { regex, ...rule }] of Object.entries(source.repository)) {
    if (regex !== undefined) {
      if (key in variables) {
        throw new Error(`${key} is both a variable and a regex production`);
      }
      regexProductions[key] = regex;
    }
    // What is left beside a regex is a rule, whatever its keys, and
    // checkStructure says what is wrong with one TextMate cannot read
    if (regex === undefined || Object.keys(rule).length > 0) {
      repository[key] = rule as TmLanguagePattern;
    }
  }
  const { name, scopeName, patterns } = source;
  return { tmLanguage: { name, scopeName, patterns, repository }, variables, regexProductions };
}

export class TmLanguageProcessor {
  // The grammar this writes out, without the variables and regex productions
  public readonly tmLanguage: TmLanguage;
  // Where the author wrote each pattern, taken before the build changes it
  public readonly paths: PatternPaths;
  private variables: Record<string, string>;
  private regexProductions: Record<string, string>;

  constructor(
    source: TmLanguageSource,
    private scopeNames: ReadonlySet<string>,
    private file: string
  ) {
    const { tmLanguage, variables, regexProductions } = placed(file, () => split(source));
    this.tmLanguage = tmLanguage;
    this.variables = variables;
    this.regexProductions = regexProductions;
    this.paths = pathsOf(tmLanguage);
  }

  // Checks the grammar and expands it into the form TextMate reads, with the
  // repository names as written. A problem it finds names the file.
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
      this.apply(new InterpolationVisitor(symbolTable, names, used));
      this.apply(new ExpandedPatternChecker());
      this.apply(new IncludePrependVisitor());
      this.apply(
        new IncludeResolutionChecker(
          new Set(Object.keys(this.tmLanguage.repository)),
          new Set(Object.keys(this.regexProductions)),
          this.scopeNames
        )
      );
      checkStructure(this.tmLanguage, this.paths);
      // Last, since a pattern of no kind is never interpolated, and what is
      // wrong with it says more than the definitions it leaves unused
      checkEveryDefinitionUsed(symbolTable, used);
    });
  }

  // A problem the visitor finds is placed where the author wrote the pattern
  private apply(visitor: TmLanguageVisitor): void {
    forEachPattern(this.tmLanguage, (pattern, path) =>
      placed(this.paths.get(pattern) ?? path, () => visitPattern(pattern, visitor))
    );
  }

  // Renames each repository entry to a short name, the most included first.
  // checkStructure has established that an include reaches every entry, so
  // each one gets a name.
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
