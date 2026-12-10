import {
  TmLanguagePatternBeginEnd,
  TmLanguagePatternMatch,
  TmLanguageVisitor,
} from "./types";
import { placed } from "./walk";

const reference = /\$\{(.*?)\}/g;

// Replaces each ${name} with its value in params, and adds each name to
// `used`. `names` holds every variable and regex production, whether or not
// params has its value yet.
export function interpolate(
  template: string,
  params: Record<string, string>,
  names: ReadonlySet<string>,
  used: Set<string>
): string {
  // A name in braces without the "$" is matched as literal text, so the
  // alternative it stands in never matches
  for (const [, name] of template.matchAll(/(?<!\$)\{([A-Za-z][\w-]*)\}/g)) {
    if (names.has(name)) {
      throw new Error(`Reference {${name}} lacks its "$" in ${template}`);
    }
  }
  const result = template.replace(reference, (_match, name) => {
    if (!(name in params)) {
      throw new Error(
        `\${${name}} names neither a variable nor a regex production`
      );
    }
    used.add(name);
    return params[name];
  });
  // A reference missing its closing brace is left in the regex as an end
  // anchor followed by text, an alternative that can never match
  if (result.includes("${")) {
    throw new Error(`Unclosed reference in ${template}`);
  }
  return result;
}

// Expands the variables in the order they are written. The variables are read
// from the top down, so each refers only to the variables above it.
export function expandVariables(
  variables: Record<string, string>,
  names: ReadonlySet<string>,
  used: Set<string>
): Record<string, string> {
  const expanded: Record<string, string> = {};
  for (const [name, value] of Object.entries(variables)) {
    expanded[name] = placed(`variables.${name}`, () => {
      for (const [, referenced] of value.matchAll(reference)) {
        if (!(referenced in expanded)) {
          throw new Error(`refers to ${referenced}, which is not a variable above it`);
        }
      }
      return interpolate(value, expanded, names, used);
    });
  }
  return expanded;
}

// Expands the regex productions of the repository. A production sits in the
// subclause of the standard that defines it, so it may refer to a production
// written before it or after it, and to any variable.
export function expandProductions(
  productions: Record<string, string>,
  variables: Record<string, string>,
  names: ReadonlySet<string>,
  used: Set<string>
): Record<string, string> {
  const expanded: Record<string, string> = { ...variables };
  const expanding: string[] = [];
  const expand = (name: string): void => {
    if (name in expanded) return;
    if (expanding.includes(name)) {
      const cycle = [...expanding.slice(expanding.indexOf(name) + 1), name];
      throw new Error(`repository.${name} refers to itself through ${cycle.join(", ")}`);
    }
    expanding.push(name);
    for (const [, referenced] of productions[name].matchAll(reference)) {
      if (referenced in productions) expand(referenced);
    }
    expanded[name] = placed(`repository.${name}`, () =>
      interpolate(productions[name], expanded, names, used)
    );
    expanding.pop();
  };
  Object.keys(productions).forEach(expand);
  return expanded;
}

export class InterpolationVisitor implements TmLanguageVisitor {
  constructor(
    private symbolTable: Record<string, string>,
    private names: ReadonlySet<string>,
    private used: Set<string>
  ) {}

  visitBeginEnd(node: TmLanguagePatternBeginEnd): void {
    node.begin = interpolate(node.begin, this.symbolTable, this.names, this.used);
    node.end = interpolate(node.end, this.symbolTable, this.names, this.used);
  }
  visitMatch(node: TmLanguagePatternMatch): void {
    node.match = interpolate(node.match, this.symbolTable, this.names, this.used);
  }
  visitPatterns(): void {}
  visitInclude(): void {}
}
