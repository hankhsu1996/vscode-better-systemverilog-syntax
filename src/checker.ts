import { compileErrorOf } from "./oniguruma";
import { RegexNode, forEachNode, isLookahead, isLookbehind, parseRegex } from "./regexTree";
import {
  TmLanguagePattern,
  TmLanguagePatternBeginEnd,
  TmLanguagePatternInclude,
  TmLanguagePatternMatch,
  TmLanguageVisitor,
  repositoryKeyOf,
} from "./types";
import { regexesOf } from "./walk";

// TextMate silently ignores an include whose repository entry does not exist,
// so a misspelled name disables a rule with no error anywhere. Every include
// must therefore resolve; this runs after IncludePrependVisitor so the injected
// includes are checked too. An include is either "#name", a repository entry
// of the same grammar, or the scope name of a grammar built alongside it.
export class IncludeResolutionChecker implements TmLanguageVisitor {
  // repositoryKeys are the entries an include can name. notIncludable says, of
  // each other entry, why nothing can include it.
  constructor(
    private repositoryKeys: ReadonlySet<string>,
    private notIncludable: ReadonlyMap<string, string>,
    private scopeNames: ReadonlySet<string>
  ) {}

  visitBeginEnd(): void {}
  visitMatch(): void {}
  visitPatterns(): void {}
  visitInclude(node: TmLanguagePatternInclude): void {
    const key = repositoryKeyOf(node.include);
    if (key === undefined) {
      if (this.scopeNames.has(node.include)) return;
      throw new Error(
        `Include "${node.include}" must name a repository entry as "#name" or the scope of a grammar built here`
      );
    }
    if (this.repositoryKeys.has(key)) return;
    const why = this.notIncludable.get(key);
    if (why !== undefined) {
      throw new Error(`Include "${node.include}" names an entry that ${why}`);
    }
    throw new Error(
      `Include "${node.include}" has no repository entry; the rule would be silently ignored`
    );
  }
}

// A rule kept in a comment is read by nothing and goes stale beside the rules
// around it
export function checkNoCommentedOutRule(source: string, file: string): void {
  source.split(/\r?\n/).forEach((line, index) => {
    if (/^\s*#\s*(- )?(include|match|begin|end|patterns|captures|beginCaptures|endCaptures|regex):/.test(line)) {
      throw new Error(`${file}:${index + 1} holds a rule in a comment; delete it or restore it`);
    }
  });
}

export class PatternChecker implements TmLanguageVisitor {
  // A group of keywords, each written out or as the ${name} of a regex
  // production that is itself a group of keywords. A keyword starts with a
  // letter and may hold digits, as bufif0 does, so a group that starts with a
  // digit is a number.
  private keywordGroup: string;
  private keywordGroupWithoutBacktick: string;
  // The ${name} of a regex production that is itself a group of keywords
  private keywordProductionReference: string;

  constructor(regexProductions: Readonly<Record<string, string>>) {
    const group = (first: string, names: readonly string[]): string => {
      const references = names.map((name) => `|\\$\\{${name}\\}`).join("");
      return `\\((?:\\?:)?(?:[${first}]${references})(?:[${first}0-9|]${references})*\\)`;
    };
    // A regex production is a group of keywords when its regex is one, and it
    // may name other such productions, so they are found until none is added
    const keywordProductions: string[] = [];
    let found: string[];
    do {
      found = Object.keys(regexProductions).filter(
        (name) =>
          !keywordProductions.includes(name) &&
          new RegExp(`^${group("a-z_", keywordProductions)}$`).test(regexProductions[name])
      );
      keywordProductions.push(...found);
    } while (found.length > 0);
    this.keywordGroup = group("a-z_`", keywordProductions);
    this.keywordGroupWithoutBacktick = group("a-z_", keywordProductions);
    this.keywordProductionReference = `\\$\\{(?:${keywordProductions.join("|")})\\}`;
  }

  private static waivedNodeNames: string[] = [
    // A time literal holds a time unit (s, ns, etc.), which follows a number
    // with no boundary between them
    "meta.time-literal.sv",
  ];

  private isWaived(node: TmLanguagePatternBeginEnd | TmLanguagePatternMatch): boolean {
    return (
      node.name !== undefined &&
      PatternChecker.waivedNodeNames.includes(node.name)
    );
  }

  private checkPattern(pattern: string, regex: RegExp, problem: string): void {
    if (regex.test(pattern)) {
      throw new Error(`Pattern ${pattern} ${problem}`);
    }
  }

  visitBeginEnd(node: TmLanguagePatternBeginEnd): void {
    if (this.isWaived(node)) return;

    const lone = "is a lone bracket; follow it with \\s*";
    this.checkPattern(node.begin, /^\\(\(|\{|\[)$/, lone);
    this.checkPattern(node.end, /^\\(\)|\}|\])$/, lone);

    this.checkKeywordsAreWholeTokens(node.begin);
    this.checkKeywordsAreWholeTokens(node.end);
  }

  visitMatch(node: TmLanguagePatternMatch): void {
    if (this.isWaived(node)) return;

    this.checkKeywordsAreWholeTokens(node.match);
  }

  // A keyword joined to more identifier characters is part of a longer name.
  // A keyword production written outside every group of keywords is a group
  // of its own.
  private checkKeywordsAreWholeTokens(pattern: string): void {
    const outsideGroups = pattern.replace(new RegExp(this.keywordGroup, "g"), "()");
    const forms: [string, string, string][] = [
      [pattern, this.keywordGroup, this.keywordGroupWithoutBacktick],
      [outsideGroups, this.keywordProductionReference, this.keywordProductionReference],
    ];
    for (const [text, group, groupWithoutBacktick] of forms) {
      if (new RegExp(`${group}(?!\\$\\{endOfIdentifier\\})`).test(text)) {
        throw new Error(`Pattern ${pattern} has a keyword group not followed by \${endOfIdentifier}`);
      }
      if (new RegExp(`(?<!\\$\\{startOfIdentifier\\})${groupWithoutBacktick}`).test(text)) {
        throw new Error(`Pattern ${pattern} has a keyword group not preceded by \${startOfIdentifier}`);
      }
    }
  }

  visitPatterns(): void {}

  visitInclude(): void {}
}

// Checks each regex as Oniguruma receives it, with every variable expanded.
// Oniguruma has to compile it, and its captures have to number groups it has,
// since TextMate ignores a capture of a group the regex does not have.
export class ExpandedPatternChecker implements TmLanguageVisitor {
  visitBeginEnd(node: TmLanguagePatternBeginEnd): void {
    this.check(node);
  }
  visitMatch(node: TmLanguagePatternMatch): void {
    this.check(node);
  }
  visitPatterns(): void {}
  visitInclude(): void {}

  private check(pattern: TmLanguagePattern): void {
    for (const { regexKey, regex, capturesKey, captures } of regexesOf(pattern)) {
      const tree = parseRegex(regex);
      checkParts(regex, tree);
      const groups = groupCountOf(tree);
      const error = compileErrorOf(regexKey === "end" ? withBackReferencesFilled(regex) : regex);
      if (error !== undefined) {
        throw new Error(`Oniguruma cannot compile the ${regexKey} ${regex}: ${error}`);
      }
      for (const group of Object.keys(captures ?? {})) {
        if (!/^\d+$/.test(group) || Number(group) > groups) {
          throw new Error(`${capturesKey}.${group} names a group the regex does not have; it has ${groups}`);
        }
      }
    }
  }
}

// A back reference in an end names a group of the begin, and TextMate puts the
// text that group matched in its place, escaped, before it compiles the end
// (vscode-textmate, BeginEndRule.getEndWithResolvedBackReferences). One
// literal character stands in for that text here.
export function withBackReferencesFilled(end: string): string {
  return end.replace(/\\(\d+)/g, "a");
}

// Refuses the parts of a regex that TextMate reads wrongly or that GitHub
// cannot compile
function checkParts(pattern: string, tree: RegexNode[][]): void {
  forEachNode(tree, (node, holders) => {
    // \b and \w count only letters, digits and "_" as word characters, but
    // "$" is an identifier character too
    if (node.kind !== "group" && (node.source === "\\b" || node.source === "\\w")) {
      throw new Error(
        `Pattern ${pattern} uses ${node.source}; use \${startOfIdentifier}, \${endOfIdentifier} or \${identifierCharacter}`
      );
    }
    // Oniguruma accepts a lookahead inside a lookbehind and then matches
    // wrongly, giving an empty match where the pattern cannot match
    if (isLookahead(node) && holders.some(isLookbehind)) {
      throw new Error(`Pattern ${pattern} has a lookahead inside a lookbehind`);
    }
    // GitHub's Linguist compiles every regex with PCRE, which refuses a
    // lookbehind unless each of its alternatives matches text of one length.
    // The alternatives may differ from each other, but the alternatives of a
    // group inside one may not.
    if (node.kind === "group" && isLookbehind(node) && node.alternatives.some((nodes) => fixedLengthOf(nodes) === undefined)) {
      throw new Error(
        `Pattern ${pattern} has a lookbehind with an alternative that matches text of more than one length; give each alternative one length, or read that text with a rule before this one`
      );
    }
  });
}

// The number of capturing groups, which number the captures
function groupCountOf(tree: RegexNode[][]): number {
  let groups = 0;
  forEachNode(tree, (node) => {
    if (node.kind === "group" && node.group === "capturing") groups++;
  });
  return groups;
}

// The length of the text these nodes match, where every match has the same
// length. A back reference, a subroutine call such as \g<-1>, \R and \X match
// text of any length.
function fixedLengthOf(nodes: RegexNode[]): number | undefined {
  let total = 0;
  for (const node of nodes) {
    if (node.repeat.min !== node.repeat.max) return undefined;
    let length: number | undefined;
    if (node.kind === "anchor" || isLookahead(node) || isLookbehind(node)) {
      length = 0;
    } else if (node.kind === "character") {
      length = /^\\(?:[1-9RX]|[kg][<{])/.test(node.source) ? undefined : 1;
    } else {
      const lengths = node.alternatives.map(fixedLengthOf);
      length = lengths.every((each) => each === lengths[0]) ? lengths[0] : undefined;
    }
    if (length === undefined) return undefined;
    total += length * node.repeat.min;
  }
  return total;
}
