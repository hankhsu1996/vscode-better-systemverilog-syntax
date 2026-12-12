import { withBackReferencesFilled } from "./checker";
import { firstMatch } from "./oniguruma";
import { TmLanguage, isPatternBeginEnd } from "./types";
import { PatternPaths, forEachPattern } from "./walk";

// Checks that code left unfinished while it is typed never takes in the token
// that closes the block or bracket around it. TextMate reads one line at a time
// and never goes back, and while a region is open the end of the region around
// it is not tried, so a region that waits for its own end runs past every
// block that holds it. A region cannot know which block holds it, so it has to
// end at every token that closes one. Runs on the expanded grammar, once
// Oniguruma is loaded.

// What ends a block or a bracket in the language each grammar reads, and what
// may end a description, which no block holds
interface Closers {
  // Each one a line of its own, at whose start every region has to end
  closers: string[];
  // The closer of each description, by its repository entry. A region written
  // in that entry may end at that closer alone.
  descriptions: Record<string, string>;
}

const closersOf: Record<string, Closers> = {
  "source-text.sv": {
    // The keywords of Annex B that close a block, and the closing brackets
    closers: [
      "end",
      "endcase",
      "endchecker",
      "endclass",
      "endclocking",
      "endconfig",
      "endfunction",
      "endgenerate",
      "endgroup",
      "endinterface",
      "endmodule",
      "endpackage",
      "endprimitive",
      "endprogram",
      "endproperty",
      "endsequence",
      "endspecify",
      "endtable",
      "endtask",
      "join",
      "join_any",
      "join_none",
      ")",
      "]",
      "}",
    ],
    // A.1.2
    descriptions: {
      "module-declaration": "endmodule",
      "udp-declaration": "endprimitive",
      "interface-declaration": "endinterface",
      "program-declaration": "endprogram",
      "checker-declaration": "endchecker",
      "package-declaration": "endpackage",
      "config-declaration": "endconfig",
    },
  },
  // A.1.1. A library map has no blocks. A declaration with no semicolon has
  // to end where the next description starts.
  "library-text.sv": {
    closers: ["library", "include", "config"],
    descriptions: {},
  },
};

// The regions the standard ends at their own closer alone, which may hold
// any other text, on any number of lines
const endedOnlyByTheirCloser = [
  // A block comment ends only at */ (5.4)
  "repository.block-comment",
  // A triple-quoted string may hold newlines and ends only at """ (5.9)
  "repository.triple-quoted-string",
  // Encoded data runs from the line after data_block to the next pragma (34.5.15)
  "repository.protect-encoded-block",
];

export function checkRegionEnds(tmLanguage: TmLanguage, paths: PatternPaths): void {
  const language = closersOf[tmLanguage.scopeName];
  if (language === undefined) {
    throw new Error(`no closers are known for ${tmLanguage.scopeName}; add them to closersOf`);
  }
  const problems: string[] = [];
  forEachPattern(tmLanguage, (pattern, path) => {
    if (!isPatternBeginEnd(pattern)) return;
    const at = paths.get(pattern) ?? path;
    if (endedOnlyByTheirCloser.includes(at)) return;
    const end = asTriedOnALaterLine(pattern.end);
    const endsAtStartOf = (line: string): boolean => firstMatch(end, line)?.start === 0;
    const description = Object.keys(language.descriptions).find(
      (key) => at === `repository.${key}` || at.startsWith(`repository.${key}.`)
    );
    if (description !== undefined && endsAtStartOf(language.descriptions[description])) return;
    // A region that ends on an empty line cannot stay open past the line it
    // starts on
    if (endsAtStartOf("")) return;
    const missed = language.closers.filter((closer) => !endsAtStartOf(closer));
    if (missed.length > 0) {
      problems.push(`${at} stays open past ${missed.join(" ")}; give its end a fail-safe`);
    }
  });
  if (problems.length > 0) {
    throw new Error(`\n${problems.map((problem) => `  ${problem}`).join("\n")}`);
  }
}

// What TextMate puts in place of the G of \G on a line after the one a begin
// matched on, so that \G matches nothing there
// (vscode-textmate, RegExpSource._buildAnchorCache). A begin that matched to
// the end of its line is the exception, since \G then matches at the start of
// the next line, so a fail-safe guarded by (?!\G) is checked here as though
// the closer were indented.
const gOnALaterLine = String.fromCodePoint(0xffff);

// An end as TextMate tries it on a line after the one its begin matched on
export function asTriedOnALaterLine(end: string): string {
  return withBackReferencesFilled(end).replace(/\\(.)/gs, (escape, character) =>
    character === "G" ? `\\${gOnALaterLine}` : escape
  );
}
