import { unreachedEntries } from "./structureChecker";
import { TmLanguage, TmLanguagePattern, isPatternBeginEnd, isPatternInclude, isPatternMatch, isPatternPatterns, repositoryKeyOf } from "./types";
import { listHoldersOf } from "./walk";

// At a position TextMate tries the regexes of one list in order, the regexes
// of its includes spread out in place, and the first that matches wins. A rule
// a list reaches twice, or a second rule with the regex of an earlier one, can
// never win there. Productions of Annex A overlap, so the lists as written
// reach most of their rules many times, and TextMate, which removes no repeat,
// would try each copy at every position.
//
// So each list is written out with every regex once. A list of includes whose
// regexes are all new to the list stays one include. One that repeats a regex
// is spread out in its place, and the rule written inline in it moves to the
// repository, where the list can name it. Then an entry no include reaches any
// more is removed.
export function removeRedundantRules(tmLanguage: TmLanguage): void {
  const { repository } = tmLanguage;
  // The rule a pattern stands for: the entry an include of this grammar names,
  // or else the pattern itself
  const ruleOf = (pattern: TmLanguagePattern): TmLanguagePattern => {
    const key = isPatternInclude(pattern) ? repositoryKeyOf(pattern.include) : undefined;
    return key === undefined ? pattern : repository[key];
  };
  // The list of includes a pattern stands for, whether written inline or named
  const includesOf = (pattern: TmLanguagePattern): TmLanguagePattern[] | undefined => {
    const rule = ruleOf(pattern);
    return isPatternPatterns(rule) ? rule.patterns : undefined;
  };

  // What a pattern gives a scanner, in order and each once: the regex of each
  // rule it reaches, and an include of another grammar, which stands for all of
  // that grammar
  const regexesGiven = new Map<TmLanguagePattern[], string[]>();
  const regexesOf = (pattern: TmLanguagePattern): string[] => {
    const rule = ruleOf(pattern);
    if (isPatternMatch(rule)) return [`regex ${rule.match}`];
    if (isPatternBeginEnd(rule)) return [`regex ${rule.begin}`];
    if (isPatternInclude(rule)) return [`grammar ${rule.include}`];
    const known = regexesGiven.get(rule.patterns);
    if (known !== undefined) return known;
    const regexes = [...new Set(rule.patterns.flatMap(regexesOf))];
    regexesGiven.set(rule.patterns, regexes);
    return regexes;
  };

  // The entries of a list of includes, as includes of their own that another
  // list can hold. One object held by two lists would be written out twice,
  // and an include in it renamed twice when the names are minified. A rule
  // written inline moves to the repository once, under a name no production
  // has, since none holds a dot.
  const movedTo = new Map<TmLanguagePattern, string>();
  const entriesOf = (includes: TmLanguagePattern[]): TmLanguagePattern[] =>
    includes.map((pattern) => {
      if (isPatternInclude(pattern)) return { include: pattern.include };
      let key = movedTo.get(pattern);
      if (key === undefined) {
        key = `inline.${movedTo.size}`;
        movedTo.set(pattern, key);
        repository[key] = pattern;
      }
      return { include: `#${key}` };
    });

  const withoutRedundantRules = (list: TmLanguagePattern[]): TmLanguagePattern[] => {
    const seen = new Set<string>();
    const kept: TmLanguagePattern[] = [];
    const keep = (pattern: TmLanguagePattern): void => {
      const regexes = regexesOf(pattern);
      if (regexes.every((regex) => !seen.has(regex))) {
        kept.push(pattern);
        regexes.forEach((regex) => seen.add(regex));
        return;
      }
      const includes = includesOf(pattern);
      if (includes !== undefined) entriesOf(includes).forEach(keep);
    };
    list.forEach(keep);
    return kept;
  };

  // Every list, found before any changes, since a rule that moves to the
  // repository holds its lists still
  const holders = listHoldersOf(tmLanguage);
  for (const holder of holders) {
    if (holder.patterns !== undefined) holder.patterns = withoutRedundantRules(holder.patterns);
  }
  // A list that kept a moved rule inline names it too, so the grammar holds
  // the rule once
  for (const holder of holders) {
    if (holder.patterns === undefined) continue;
    holder.patterns = holder.patterns.map((pattern) => {
      const key = movedTo.get(pattern);
      return key === undefined ? pattern : { include: `#${key}` };
    });
  }

  for (const key of unreachedEntries(tmLanguage)) {
    delete repository[key];
  }
}
