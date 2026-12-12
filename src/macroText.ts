import { unreachedEntries } from "./structureChecker";
import {
  TmLanguage,
  TmLanguagePattern,
  TmLanguagePatternBeginEnd,
  isPatternBeginEnd,
  isPatternInclude,
  isPatternPatterns,
  repositoryKeyOf,
} from "./types";
import { forEachPattern, forEachPatternIn } from "./walk";

// The regions inside which a newline does not end the macro text (22.5.1)
const heldAcrossMacroTextNewlines = ["repository.block-comment", "repository.triple-quoted-string"];

// The text of a text macro is any fragment of source, and it ends at the first
// newline that no backslash continues (22.5.1), so whatever the fragment opens
// ends there too. TextMate tries only the end of the innermost open region, and
// a region's end is the same wherever the region is included, so a region
// opened in macro text needs an end of its own. Sublime gives the same answer
// with with_prototype, which TextMate lacks.
//
// So each region whose contextKind is macroText reads its text with copies of
// the rules it reaches, in which every region also ends where the macro text
// ends. A block comment and a triple-quoted string keep their end, since the
// macro text goes on past a newline inside them. A copy is written to the
// repository under the entry's name and a suffix no production has, since none
// holds a dot, and reaches only copies. An entry that only macro text reaches,
// such as macro-text itself, is then left out, since only its copy is read.
//
// Each copy is added to paths where the rule it copies is written, so that
// what reports on the rules as written reads a copy as the rule it copies.
export function endRegionsWithTheirMacroText(tmLanguage: TmLanguage, paths: Map<TmLanguagePattern, string>): void {
  const { repository } = tmLanguage;
  const macroTextRegions: TmLanguagePatternBeginEnd[] = [];
  forEachPattern(tmLanguage, (pattern) => {
    if (isPatternBeginEnd(pattern) && pattern.contextKind === "macroText") macroTextRegions.push(pattern);
  });
  // A copy's name does not say which end it was made for, so there is one
  const macroTextEnds = new Set(macroTextRegions.map((region) => region.end));
  if (macroTextEnds.size > 1) {
    throw new Error(`the regions whose contextKind is macroText end at ${[...macroTextEnds].join(" and ")}; give them one end`);
  }
  const [macroTextEnd] = macroTextEnds;
  if (macroTextEnd === undefined) return;

  const keepsItsEnd = (region: TmLanguagePattern): boolean =>
    heldAcrossMacroTextNewlines.includes(paths.get(region) ?? "");

  // Whether a pattern can open a region that has to end with the macro text,
  // itself or through what it includes. An entry is taken to open none until
  // its patterns show one, and the entries are read again until nothing
  // changes, since entries include each other in cycles.
  const opening = new Set<string>();
  const opens = (pattern: TmLanguagePattern): boolean => {
    if (isPatternInclude(pattern)) {
      const key = repositoryKeyOf(pattern.include);
      return key !== undefined && opening.has(key);
    }
    if (isPatternBeginEnd(pattern) && !keepsItsEnd(pattern)) return true;
    return (isPatternBeginEnd(pattern) || isPatternPatterns(pattern)) && (pattern.patterns ?? []).some(opens);
  };
  for (let changed = true; changed; ) {
    changed = false;
    for (const [key, entry] of Object.entries(repository)) {
      if (!opening.has(key) && opens(entry)) {
        opening.add(key);
        changed = true;
      }
    }
  }

  // A pattern as it reads in macro text. One object held by two lists would
  // be written out twice and an include in it renamed twice when the names
  // are minified, so what is not copied is cloned.
  const copies: Record<string, TmLanguagePattern> = {};
  const inMacroText = (pattern: TmLanguagePattern): TmLanguagePattern => {
    if (isPatternInclude(pattern)) {
      const key = repositoryKeyOf(pattern.include);
      if (key === undefined || !opening.has(key)) return { include: pattern.include };
      const copyKey = `${key}.in-macro-text`;
      if (!(copyKey in copies)) {
        // The name is claimed before the copy is made, so an entry that
        // reaches itself includes the copy being made instead of copying again
        copies[copyKey] = repository[key];
        copies[copyKey] = copied(repository[key]);
      }
      return { include: `#${copyKey}` };
    }
    if (!opens(pattern)) return structuredClone(pattern);
    const { patterns, ...rest } = pattern as TmLanguagePattern & { patterns?: TmLanguagePattern[] };
    const copy = structuredClone(rest) as TmLanguagePattern & { patterns?: TmLanguagePattern[] };
    if (patterns !== undefined) copy.patterns = patterns.map(inMacroText);
    if (isPatternBeginEnd(copy) && !keepsItsEnd(pattern)) {
      copy.end = `(?:${copy.end})|${macroTextEnd}`;
    }
    return copy;
  };

  // A copy holds what it copies in the same places, the patterns of its
  // captures included. Every copy lies under an entry's copy or under a
  // pattern of a macro text region, so each is placed once.
  const copied = (pattern: TmLanguagePattern): TmLanguagePattern => {
    const copy = inMacroText(pattern);
    const originalPaths: (string | undefined)[] = [];
    forEachPatternIn(pattern, "", (inner) => originalPaths.push(paths.get(inner)));
    let index = 0;
    forEachPatternIn(copy, "", (inner) => {
      const path = originalPaths[index++];
      if (path !== undefined) paths.set(inner, path);
    });
    return copy;
  };

  // An entry the author left unreached is still reported as written
  const unreachedAsWritten = new Set(unreachedEntries(tmLanguage));
  for (const region of macroTextRegions) {
    region.patterns = (region.patterns ?? []).map(copied);
  }
  Object.assign(repository, copies);
  for (const key of unreachedEntries(tmLanguage)) {
    if (!unreachedAsWritten.has(key)) delete repository[key];
  }
}
