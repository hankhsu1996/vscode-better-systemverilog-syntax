import { TmLanguage, TmLanguagePattern, TmLanguagePatternInclude, isPatternInclude, repositoryKeyOf } from "./types";
import { forEachPattern, regexesOf } from "./walk";

// A rule includes a production by the name Annex A gives it. Where that
// production is recorded as readBy, TextMate is given the entry that reads it
// instead, since the records are left out of what it reads.
//
// Two productions of one list can be read by one entry, as concatenation and
// multiple_concatenation are. TextMate would try the second include for
// nothing, so only the first is kept. Two includes of one name are the
// author's to remove, which checkStructure says.
export function includeReaders(tmLanguage: TmLanguage, readers: ReadonlyMap<string, string>): void {
  // The name each include that now names a reader was written with
  const written = new Map<TmLanguagePatternInclude, string>();
  forEachPattern(tmLanguage, (pattern) => {
    if (!isPatternInclude(pattern)) return;
    const key = repositoryKeyOf(pattern.include);
    const reader = key === undefined ? undefined : readers.get(key);
    if (reader === undefined) return;
    written.set(pattern, pattern.include);
    pattern.include = `#${reader}`;
  });
  // An include is dropped where the list already reaches its entry under
  // another name
  const withoutRepeats = (list: TmLanguagePattern[]): TmLanguagePattern[] => {
    const names = new Set<string>();
    const reached = new Set<string>();
    return list.filter((pattern) => {
      if (!isPatternInclude(pattern)) return true;
      const name = written.get(pattern) ?? pattern.include;
      const drop = reached.has(pattern.include) && !names.has(name);
      names.add(name);
      reached.add(pattern.include);
      return !drop;
    });
  };
  tmLanguage.patterns = withoutRepeats(tmLanguage.patterns);
  forEachPattern(tmLanguage, (pattern) => {
    if ("patterns" in pattern && pattern.patterns !== undefined) {
      pattern.patterns = withoutRepeats(pattern.patterns);
    }
    for (const { captures } of regexesOf(pattern)) {
      for (const capture of Object.values(captures ?? {})) {
        if (capture.patterns !== undefined) capture.patterns = withoutRepeats(capture.patterns);
      }
    }
  });
}
