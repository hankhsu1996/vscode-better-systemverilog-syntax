import {
  TmLanguageVisitor,
  TmLanguagePatternInclude,
  repositoryKeyOf,
} from "./types";

// Only repository includes are counted and renamed. An include of another
// grammar names nothing in this repository.

export class IncludeFrequencyCounter implements TmLanguageVisitor {
  private includeFrequency: Record<string, number> = {};

  visitBeginEnd(): void {}
  visitMatch(): void {}
  visitPatterns(): void {}
  visitInclude(node: TmLanguagePatternInclude): void {
    const includeKey = repositoryKeyOf(node.include);
    if (includeKey === undefined) return;
    this.includeFrequency[includeKey] =
      (this.includeFrequency[includeKey] ?? 0) + 1;
  }

  public getSortedIncludeKeys(): string[] {
    return Object.keys(this.includeFrequency).sort(
      (a, b) => this.includeFrequency[b] - this.includeFrequency[a]
    );
  }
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
    const key = repositoryKeyOf(node.include);
    if (key === undefined) return;
    // The new names were made from these same includes, so each one has a new name
    node.include = `#${this.patternNameMap[key]}`;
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
