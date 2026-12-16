// A regex taken apart into the parts the build's checks ask about, in the
// syntax Oniguruma reads: escapes, character classes, alternatives, groups,
// lookarounds, and how often each part may match.

export type GroupKind =
  | "capturing"
  | "nonCapturing"
  | "lookahead"
  | "negativeLookahead"
  | "lookbehind"
  | "negativeLookbehind";

// The fewest and the most times a part matches, as its quantifier says. A part
// without one matches once.
export type Repeat = { min: number; max: number };

export type RegexNode =
  // One character of the text: a literal, an escape such as \s, a class, or "."
  | { kind: "character"; source: string; repeat: Repeat }
  // A position rather than a character: ^, $, \A, \G, \z, \Z, \b and \B
  | { kind: "anchor"; source: string; repeat: Repeat }
  | { kind: "group"; group: GroupKind; alternatives: RegexNode[][]; repeat: Repeat };

// The alternatives of a regex, each the nodes it matches in order
export function parseRegex(regex: string): RegexNode[][] {
  const { alternatives, end } = parseAlternatives(regex, 0);
  if (end < regex.length) {
    throw new Error(`Pattern ${regex} closes a group it never opened`);
  }
  return alternatives;
}

// Calls visit on every node, with the groups that hold it, outermost first
export function forEachNode(
  alternatives: RegexNode[][],
  visit: (node: RegexNode, holders: readonly RegexNode[]) => void,
  holders: readonly RegexNode[] = []
): void {
  for (const alternative of alternatives) {
    for (const node of alternative) {
      visit(node, holders);
      if (node.kind === "group") {
        forEachNode(node.alternatives, visit, [...holders, node]);
      }
    }
  }
}

export function isLookbehind(node: RegexNode): boolean {
  return node.kind === "group" && (node.group === "lookbehind" || node.group === "negativeLookbehind");
}

export function isLookahead(node: RegexNode): boolean {
  return node.kind === "group" && (node.group === "lookahead" || node.group === "negativeLookahead");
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

const groupOpeners: [string, GroupKind][] = [
  ["(?<=", "lookbehind"],
  ["(?<!", "negativeLookbehind"],
  ["(?=", "lookahead"],
  ["(?!", "negativeLookahead"],
  ["(?:", "nonCapturing"],
  ["(?>", "nonCapturing"],
];

function parseAlternatives(regex: string, start: number): { alternatives: RegexNode[][]; end: number } {
  const alternatives: RegexNode[][] = [[]];
  let i = start;
  while (i < regex.length && regex[i] !== ")") {
    const c = regex[i];
    if (c === "|") {
      alternatives.push([]);
      i++;
      continue;
    }
    let part: { kind: "character" | "anchor"; source: string } | { kind: "group"; group: GroupKind; alternatives: RegexNode[][] };
    if (c === "(") {
      const opener = groupOpeners.find(([text]) => regex.startsWith(text, i));
      if (opener === undefined && regex[i + 1] === "?") {
        throw new Error(`Pattern ${regex} has a group of a kind the build does not read, at ${regex.substring(i, i + 4)}`);
      }
      const [text, group] = opener ?? ["(", "capturing"];
      const inner = parseAlternatives(regex, i + text.length);
      if (inner.end >= regex.length) {
        throw new Error(`Pattern ${regex} has an unclosed group`);
      }
      i = inner.end + 1;
      part = { kind: "group", group, alternatives: inner.alternatives };
    } else if (c === "[") {
      const end = endOfCharacterClass(regex, i);
      part = { kind: "character", source: regex.substring(i, end + 1) };
      i = end + 1;
    } else if (c === "\\") {
      const length = escapeLengthAt(regex, i);
      const source = regex.substring(i, i + length);
      part = { kind: /^\\[AGzZbB]$/.test(source) ? "anchor" : "character", source };
      i += length;
    } else if (c === "^" || c === "$") {
      part = { kind: "anchor", source: c };
      i++;
    } else {
      part = { kind: "character", source: c };
      i++;
    }
    const quantifier = quantifierPattern.exec(regex.substring(i));
    alternatives[alternatives.length - 1].push({ ...part, repeat: repeatOf(quantifier?.[1]) });
    i += quantifier?.[0].length ?? 0;
  }
  return { alternatives, end: i };
}

// An escape is a backslash and one character, or one with an argument in
// braces or angle brackets, as \x{41}, \k<name> and \g<-1> have
function escapeLengthAt(regex: string, at: number): number {
  const argument = /^\\[xpPkg](\{[^}]*\}|<[^>]*>)/.exec(regex.substring(at));
  return argument === null ? 2 : argument[0].length;
}

// A quantifier, and after it the ? or + that makes it lazy or possessive
const quantifierPattern = /^([*+?]|\{(?:\d+,?\d*|,\d+)\})[?+]?/;

// In Oniguruma {n,} has no upper bound and {,m} no lower one
function repeatOf(quantifier: string | undefined): Repeat {
  if (quantifier === undefined) return { min: 1, max: 1 };
  if (quantifier === "*") return { min: 0, max: Infinity };
  if (quantifier === "+") return { min: 1, max: Infinity };
  if (quantifier === "?") return { min: 0, max: 1 };
  const [min, max] = quantifier.slice(1, -1).split(",");
  return { min: Number(min), max: max === undefined ? Number(min) : max === "" ? Infinity : Number(max) };
}
