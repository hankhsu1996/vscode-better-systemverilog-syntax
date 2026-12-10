import {
  TmLanguageVisitor,
  TmLanguagePatternInclude,
  isRepositoryInclude,
} from "./types";

// Only repository includes are counted and renamed. An include of another
// grammar names nothing in this repository.

export class IncludeFrequencyCounter implements TmLanguageVisitor {
  private includeFrequency: Record<string, number> = {};

  visitBeginEnd(): void {}
  visitMatch(): void {}
  visitPatterns(): void {}
  visitInclude(node: TmLanguagePatternInclude): void {
    if (!isRepositoryInclude(node.include)) return;
    const includeKey = node.include.substring(1);
    this.includeFrequency[includeKey] =
      (this.includeFrequency[includeKey] ?? 0) + 1;
  }

  public getSortedIncludeKeys(): string[] {
    return Object.keys(this.includeFrequency).sort(
      (a, b) => this.includeFrequency[b] - this.includeFrequency[a]
    );
  }
}

// The new names were made from these same includes, so each one has a new name
export function getNewInclude(
  include: string,
  patternNameMap: Record<string, string>
): string {
  return `#${patternNameMap[include.substring(1)]}`;
}

export class PatternRenamer implements TmLanguageVisitor {
  private patternNameMap: Record<string, string>;

  constructor(patternNameMap: Record<string, string>) {
    this.patternNameMap = patternNameMap;
  }

  visitBeginEnd(): void {}
  visitMatch(): void {}
  visitPatterns(): void {}
  visitInclude(node: TmLanguagePatternInclude): void {
    if (!isRepositoryInclude(node.include)) return;
    node.include = getNewInclude(node.include, this.patternNameMap);
  }
}

export function generateName(index: number): string {
  const alphabet = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ";
  const base = alphabet.length;
  let name = "";
  do {
    name = alphabet[index % base] + name;
    index = Math.floor(index / base);
  } while (index > 0);
  return name;
}
