import {
  TmLanguagePatternBeginEnd,
  TmLanguagePatternMatch,
  TmLanguageVisitor,
} from "./types";

export function interpolate(
  template: string,
  params: Record<string, string>
): string {
  const result = template.replace(/\$\{(.*?)\}/g, (_match, name) => {
    if (!(name in params)) {
      throw new Error(`Variable ${name} not found`);
    }
    return params[name];
  });
  // A reference missing its closing brace is left in the regex as an end
  // anchor followed by text, an alternative that can never match
  if (result.includes("${")) {
    throw new Error(`Unclosed variable reference in ${template}`);
  }
  return result;
}

export class InterpolationVisitor implements TmLanguageVisitor {
  constructor(private symbolTable: Record<string, string>) {}

  visitBeginEnd(node: TmLanguagePatternBeginEnd): void {
    node.begin = interpolate(node.begin, this.symbolTable);
    node.end = interpolate(node.end, this.symbolTable);
  }
  visitMatch(node: TmLanguagePatternMatch): void {
    node.match = interpolate(node.match, this.symbolTable);
  }
  visitPatterns(): void {}
  visitInclude(): void {}
  visitNameOnly(): void {}
}
