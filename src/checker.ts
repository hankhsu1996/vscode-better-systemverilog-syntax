import {
  TmLanguagePattern,
  TmLanguagePatternBeginEnd,
  TmLanguagePatternInclude,
  TmLanguagePatternMatch,
  TmLanguageVisitor,
  isRepositoryInclude,
} from "./types";

// TextMate silently ignores an include whose repository entry does not exist,
// so a misspelled name disables a rule with no error anywhere. Every include
// must therefore resolve; this runs after IncludePrependVisitor so the injected
// includes are checked too. An include is either "#name", a repository entry
// of the same grammar, or the scope name of a grammar built alongside it.
export class IncludeResolutionChecker implements TmLanguageVisitor {
  constructor(
    private repositoryKeys: ReadonlySet<string>,
    private scopeNames: ReadonlySet<string>
  ) {}

  visitBeginEnd(): void {}
  visitMatch(): void {}
  visitPatterns(): void {}
  visitInclude(node: TmLanguagePatternInclude): void {
    if (!isRepositoryInclude(node.include)) {
      if (this.scopeNames.has(node.include)) return;
      throw new Error(
        `Include "${node.include}" must name a repository entry as "#name" or the scope of a grammar built here`
      );
    }
    const key = node.include.substring(1);
    if (!this.repositoryKeys.has(key)) {
      throw new Error(
        `Include "${node.include}" has no repository entry; the rule would be silently ignored`
      );
    }
  }
  visitNameOnly(): void {}
}

export class PatternChecker implements TmLanguageVisitor {
  private static waivedNodeNames: string[] = [
    // These two patterns hold time units (s, ns, etc.), which follow a number
    // with no boundary between them
    "meta.time-literal.sv",
    "constant.numeric.time-unit.sv",
  ];

  private isWaived(node: TmLanguagePattern): boolean {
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

    // A region that ends only on its closing bracket runs past the enclosing
    // block while the code is half typed, so the end needs a fail-safe
    this.checkPattern(
      node.end,
      /^\(\\(\)|\]|\})\)(\\s\*)?$/,
      "ends only on its bracket; give it a fail-safe end"
    );

    this.checkKeywordsAreWholeTokens(node.begin);
    this.checkKeywordsAreWholeTokens(node.end);
  }

  visitMatch(node: TmLanguagePatternMatch): void {
    if (this.isWaived(node)) return;

    this.checkKeywordsAreWholeTokens(node.match);
  }

  // A keyword joined to more identifier characters is part of a longer name
  private checkKeywordsAreWholeTokens(pattern: string): void {
    this.checkPattern(
      pattern,
      /\([a-z_\|\`]+\)(?!\$\{endOfIdentifier\})/,
      "has a keyword group not followed by ${endOfIdentifier}"
    );
    this.checkPattern(
      pattern,
      /(?<!\$\{startOfIdentifier\})\([a-z_\|]+\)/,
      "has a keyword group not preceded by ${startOfIdentifier}"
    );
  }

  visitPatterns(): void {}

  visitInclude(): void {}

  visitNameOnly(): void {}
}

// Checks each regex as Oniguruma receives it, with every variable expanded
export class ExpandedPatternChecker implements TmLanguageVisitor {
  visitBeginEnd(node: TmLanguagePatternBeginEnd): void {
    checkExpandedPattern(node.begin);
    checkExpandedPattern(node.end);
  }
  visitMatch(node: TmLanguagePatternMatch): void {
    checkExpandedPattern(node.match);
  }
  visitPatterns(): void {}
  visitInclude(): void {}
  visitNameOnly(): void {}
}

function checkExpandedPattern(pattern: string): void {
  const groupIsLookbehind: boolean[] = [];
  let lookbehindDepth = 0;
  for (let i = 0; i < pattern.length; i++) {
    const c = pattern[i];
    if (c === "\\") {
      // \b and \w count only letters, digits and "_" as word characters, but
      // "$" is an identifier character too
      if (pattern[i + 1] === "b" || pattern[i + 1] === "w") {
        throw new Error(
          `Pattern ${pattern} uses \\${pattern[i + 1]}; use \${startOfIdentifier}, \${endOfIdentifier} or \${identifierCharacter}`
        );
      }
      i++;
    } else if (c === "[") {
      i = endOfCharacterClass(pattern, i);
    } else if (c === "(") {
      const lookbehind = /^\(\?<[=!]/.test(pattern.substring(i));
      // Oniguruma accepts a lookahead inside a lookbehind and then matches
      // wrongly, giving an empty match where the pattern cannot match
      if (lookbehindDepth > 0 && /^\(\?[=!]/.test(pattern.substring(i))) {
        throw new Error(`Pattern ${pattern} has a lookahead inside a lookbehind`);
      }
      groupIsLookbehind.push(lookbehind);
      if (lookbehind) lookbehindDepth++;
    } else if (c === ")") {
      if (groupIsLookbehind.pop()) lookbehindDepth--;
    }
  }
}

// The index of the "]" that closes the class opened at `open`. A class may
// hold escapes and classes of its own, and a "]" first in a class, after any
// "^", is a literal.
function endOfCharacterClass(pattern: string, open: number): number {
  let depth = 0;
  for (let i = open; i < pattern.length; i++) {
    const c = pattern[i];
    if (c === "\\") {
      i++;
    } else if (c === "[") {
      depth++;
      if (pattern[i + 1] === "^") i++;
      if (pattern[i + 1] === "]") i++;
    } else if (c === "]") {
      depth--;
      if (depth === 0) return i;
    }
  }
  throw new Error(`Pattern ${pattern} has an unclosed character class`);
}
