// A regex taken apart into the parts the build's checks ask about, in the
// syntax Oniguruma reads: escapes, character classes, alternatives, groups and
// lookarounds. Of a quantifier only whether it lets a group be left out is
// kept, since no check asks how often a part repeats.

export type GroupKind =
  | "capturing"
  | "nonCapturing"
  | "lookahead"
  | "negativeLookahead"
  | "lookbehind"
  | "negativeLookbehind";

export type RegexNode =
  // One character of the text: a literal, an escape such as \s, a class, or "."
  | { kind: "character"; source: string }
  // A position rather than a character: ^, $, \A, \G, \z, \Z, \b and \B
  | { kind: "anchor"; source: string }
  | { kind: "group"; group: GroupKind; alternatives: RegexNode[][]; optional: boolean };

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

// The words a group spells out letter by letter, one for each alternative, or
// none where an alternative is anything else
export function spelledOutWords(node: RegexNode | undefined): string[] {
  if (node?.kind !== "group" || (node.group !== "capturing" && node.group !== "nonCapturing")) return [];
  const words = node.alternatives.map((alternative) => {
    if (alternative.length === 1 && alternative[0].kind === "group") return spelledOutWords(alternative[0]);
    const letters = alternative.map((part) => (part.kind === "character" && /^\w$/.test(part.source) ? part.source : ""));
    return alternative.length > 0 && letters.every(Boolean) ? [letters.join("")] : [];
  });
  return words.every((spelled) => spelled.length > 0) ? words.flat() : [];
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
    let node: RegexNode;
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
      node = { kind: "group", group, alternatives: inner.alternatives, optional: mayBeLeftOut(regex, i) };
    } else if (c === "[") {
      const end = endOfCharacterClass(regex, i);
      node = { kind: "character", source: regex.substring(i, end + 1) };
      i = end + 1;
    } else if (c === "\\") {
      const length = escapeLengthAt(regex, i);
      const source = regex.substring(i, i + length);
      node = /^\\[AGzZbB]$/.test(source) ? { kind: "anchor", source } : { kind: "character", source };
      i += length;
    } else if (c === "^" || c === "$") {
      node = { kind: "anchor", source: c };
      i++;
    } else {
      node = { kind: "character", source: c };
      i++;
    }
    alternatives[alternatives.length - 1].push(node);
    i = afterQuantifier(regex, i);
  }
  return { alternatives, end: i };
}

// An escape is a backslash and one character, or one with an argument in
// braces or angle brackets, as \x{41}, \k<name> and \g<-1> have
function escapeLengthAt(regex: string, at: number): number {
  const argument = /^\\[xpPkg](\{[^}]*\}|<[^>]*>)/.exec(regex.substring(at));
  return argument === null ? 2 : argument[0].length;
}

const quantifierPattern = /^(?:[*+?]|\{(?:\d+,?\d*|,\d+)\})[?+]?/;

function afterQuantifier(regex: string, at: number): number {
  const quantifier = quantifierPattern.exec(regex.substring(at));
  return quantifier === null ? at : at + quantifier[0].length;
}

// Whether the quantifier at `at`, if any, lets the part before it match zero
// times
function mayBeLeftOut(regex: string, at: number): boolean {
  const quantifier = quantifierPattern.exec(regex.substring(at));
  return quantifier !== null && /^(?:[*?]|\{0*(?:,\d*)?\}|\{,\d+\})/.test(quantifier[0]);
}
