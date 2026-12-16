import { RegexNode, isLookahead, isLookbehind, parseRegex } from "./regexTree";
import { TmLanguage } from "./types";
import { PatternPaths, forEachPattern, placed, regexesOf } from "./walk";

// Checks that every begin, match and end reads one token. TextMate tries a
// regex against one line, and white space, a comment or a line break may
// stand between any two tokens (5.3, 5.4), so a regex that reads a second
// token, or looks past white space to decide, reads the same code differently
// once it is written across lines. A construct whose kind takes more than one
// token to tell is a region opened at its first token, whose children read the
// rest. White space before the token, and after it at the end of the regex, is
// read with the token.
//
// Two kinds of rule are left out. A rule that starts at a name guesses what
// the name is from the token after it, as in `t x;`, where t is a type; on
// separate lines only a parser could tell. And a compiler directive is all on
// one line (22.1). One part of a rule is left out too. An end that starts with
// the keyword closing a block, or right after it where a child region read the
// keyword, reads the label after it, as in `endmodule : m`, in a group that may
// be left out: an end leaves one region, so a label on a later line can be read
// by no rule of the block it closes.
//
// A name may be spelled out letter by letter, as the methods built into an
// array are, so `isKeyword` tells a spelled-out word that is a name from one
// that is a keyword (Annex B).
export function checkRulesReadOneToken(
  tmLanguage: TmLanguage,
  paths: PatternPaths,
  expand: (regex: string) => string,
  isKeyword: (word: string) => boolean
): void {
  const problems: string[] = [];
  forEachPattern(tmLanguage, (pattern, path) => {
    const at = paths.get(pattern) ?? path;
    for (const { regexKey, regex } of regexesOf(pattern)) {
      const alternatives = placed(`${at}.${regexKey}`, () => parseRegex(expand(regex)));
      const readsPast = (alternative: RegexNode[]): boolean =>
        readsPastItsFirstToken(regexKey === "end" ? withoutLabel(alternative) : alternative, isKeyword);
      if (alternatives.some(readsPast)) {
        problems.push(`${at}.${regexKey} ${regex}`);
      }
    }
  });
  if (problems.length > 0) {
    throw new Error(
      `each of these reads past its first token; open a region at that token and read the rest with its children\n${problems
        .map((problem) => `  ${problem}`)
        .join("\n")}`
    );
  }
}

function readsPastItsFirstToken(alternative: RegexNode[], isKeyword: (word: string) => boolean): boolean {
  const fromToken = fromFirstToken(alternative);
  const first = firstCharactersOf(fromToken);
  if (first.some((character) => startsAName(character) || character.source === "`")) return false;
  if (spelledOutWords(fromToken[0]).some((word) => !isKeyword(word))) return false;
  return readsPast(fromToken, true);
}

// The words a group spells out letter by letter, one for each alternative, or
// none where an alternative is anything else
function spelledOutWords(node: RegexNode | undefined): string[] {
  if (node?.kind !== "group" || (node.group !== "capturing" && node.group !== "nonCapturing")) return [];
  const words = node.alternatives.map((alternative) => {
    if (alternative.length === 1 && alternative[0].kind === "group") return spelledOutWords(alternative[0]);
    const letters = alternative.map((part) => (part.kind === "character" && /^\w$/.test(part.source) ? part.source : ""));
    return alternative.length > 0 && letters.every(Boolean) ? [letters.join("")] : [];
  });
  return words.every((spelled) => spelled.length > 0) ? words.flat() : [];
}

// The nodes from the first token on. What stands before it, white space and
// tests of the position such as (?!\G), is left out, also at the start of a
// lookahead that the first token begins with.
function fromFirstToken(alternative: RegexNode[]): RegexNode[] {
  const start = alternative.findIndex(
    (node) => !isLookbehind(node) && node.kind !== "anchor" && !isWhiteSpace(node) && !testsOnlyThePosition(node)
  );
  if (start === -1) return [];
  const [first, ...rest] = alternative.slice(start);
  return first.kind === "group" && isLookahead(first)
    ? [{ ...first, alternatives: first.alternatives.map(fromFirstToken) }, ...rest]
    : [first, ...rest];
}

function testsOnlyThePosition(node: RegexNode): boolean {
  return isLookahead(node) && node.kind === "group" && node.alternatives.every((nodes) => nodes.every(({ kind }) => kind === "anchor"));
}

// An end at a keyword, without the groups after the keyword that may be left
// out, where it reads the label of the block it closes. The end starts with
// the keyword, or right after it, in a lookbehind, where a child region read
// the keyword. A keyword is spelled with literal letters.
function withoutLabel(alternative: RegexNode[]): RegexNode[] {
  const areLetters = (nodes: RegexNode[]): boolean =>
    nodes.length > 0 && nodes.every((node) => node.kind === "character" && /^[a-z]$/.test(node.source));
  const [head] = alternative;
  const startsWithAKeyword = areLetters(firstCharactersOf(fromFirstToken(alternative)));
  const afterAKeyword = head?.kind === "group" && head.group === "lookbehind" && head.alternatives.every(areLetters);
  return startsWithAKeyword || afterAKeyword
    ? alternative.filter((node) => !(node.kind === "group" && node.repeat.min === 0))
    : alternative;
}

// Whether white space in these nodes is followed by more to match or to look
// at. `last` says whether the nodes end the regex, or the lookahead they are
// in.
function readsPast(nodes: RegexNode[], last: boolean): boolean {
  return nodes.some((node, index) => {
    const nothingAfter = last && nodes.slice(index + 1).every(isWhiteSpace);
    if (isWhiteSpace(node)) return !nothingAfter;
    if (node.kind !== "group" || isLookbehind(node)) return false;
    return node.alternatives.some((alternative) => readsPast(alternative, isLookahead(node) || nothingAfter));
  });
}

// White space between tokens, which a regex writes as \s. A literal space is
// part of a token, as in a format specification of a string (21.2.1.3).
function isWhiteSpace(node: RegexNode): boolean {
  return node.kind === "character" && (node.source === "\\s" || /^\[[^^].*\\s/.test(node.source));
}

type Character = Extract<RegexNode, { kind: "character" }>;

// The characters a regex may start its first token with, looking into its
// groups and into the lookaheads that say what comes
function firstCharactersOf(nodes: RegexNode[]): Character[] {
  for (const node of nodes) {
    if (isWhiteSpace(node)) continue;
    if (node.kind === "character") return [node];
    if (node.kind === "anchor" || isLookbehind(node) || node.group === "negativeLookahead") continue;
    const characters = node.alternatives.flatMap(firstCharactersOf);
    if (characters.length > 0) return characters;
  }
  return [];
}

// A class that takes a letter starts a name, and so does the backslash of an
// escaped identifier (5.6.1). A keyword is spelled with literal letters.
function startsAName(character: Character): boolean {
  if (character.source === "\\\\") return true;
  if (!character.source.startsWith("[")) return false;
  const characterClass = new RegExp(`^${character.source}$`);
  return characterClass.test("a") || characterClass.test("A");
}
