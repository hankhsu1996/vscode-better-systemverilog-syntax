import {
  TmLanguageVisitor,
  TmLanguagePatternBeginEnd,
  ContextKind,
  CONTEXT_KINDS,
  isContextKind,
} from "./types";

// Which global rules get prepended into a begin/end region, keyed by the
// region's declared `contextKind` (default "code"). Inside pure text (ordinary
// strings, comments, and the file paths of a library map) `//`, `/* */`, and
// git markers are literal characters, not tokens, so nothing is injected. Only
// the `define `"..."` construct expands macros, so it alone keeps the
// compiler-directive include. Macro text is code. Where the first token of a
// region starts a child, such as the name after "program", a text macro usage
// may stand for that token, and read first it would stand outside the child's
// scope. So such a region reads a text macro usage only where it lists the
// include itself, after the child. Any other directive stands between tokens.
const CODE_INCLUDES = ["#comment", "#compiler-directive", "#git-conflict-marker"];
const INJECTED_INCLUDES: Record<ContextKind, string[]> = {
  code: CODE_INCLUDES,
  macroText: CODE_INCLUDES,
  literal: [],
  macroString: ["#compiler-directive"],
  firstTokenInChild: ["#comment", "#named-compiler-directive", "#git-conflict-marker"],
};

export class IncludePrependVisitor implements TmLanguageVisitor {
  visitBeginEnd(node: TmLanguagePatternBeginEnd): void {
    // contextKind is authored in YAML, so validate the raw value rather than
    // trusting the compile-time type.
    const raw: unknown = node.contextKind;

    if (raw !== undefined && !isContextKind(raw)) {
      throw new Error(
        `contextKind "${String(raw)}" is not one of ${CONTEXT_KINDS.join(", ")}`
      );
    }
    const kind: ContextKind = raw ?? "code";

    const includes = INJECTED_INCLUDES[kind];
    if (includes.length > 0) {
      node.patterns = [
        ...includes.map((include) => ({ include })),
        ...(node.patterns ?? []),
      ];
    }
  }
  visitMatch(): void {}
  visitPatterns(): void {}
  visitInclude(): void {}
}
