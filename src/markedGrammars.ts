// The grammars of this tree, built in process with every match rule and
// begin/end rule given a scope of its own, so a token says which rules it went
// through. The commands that report on rules read these, never the built JSON,
// whose repository names are minified.
import * as textmate from "vscode-textmate";
import { readGrammarSources, scopeNamesOf } from "./grammarSources";
import { TmLanguageProcessor } from "./tmLanguageProcessor";
import { Grammars } from "./testTokens";
import { TmLanguage, isPatternBeginEnd, isPatternMatch } from "./types";
import { PatternPaths, forEachPattern } from "./walk";

const markerPrefix = "rule.";

export interface MarkedGrammar {
  file: string;
  tmLanguage: TmLanguage;
  // Where each pattern is written in the YAML
  paths: PatternPaths;
  // Where each marked rule is written, by its marker scope
  rules: Map<string, string>;
}

function markRules(tmLanguage: TmLanguage, grammarName: string, paths: PatternPaths): Map<string, string> {
  const rules = new Map<string, string>();
  // A rule the build copies is written once, so the copies share its marker
  const markers = new Map<string, string>();
  forEachPattern(tmLanguage, (pattern, path) => {
    if (!isPatternMatch(pattern) && !isPatternBeginEnd(pattern)) return;
    const at = paths.get(pattern) ?? path;
    let marker = markers.get(at);
    if (marker === undefined) {
      marker = `${markerPrefix}${grammarName}.${rules.size}`;
      markers.set(at, marker);
      rules.set(marker, at);
    }
    pattern.name = pattern.name === undefined ? marker : `${pattern.name} ${marker}`;
  });
  return rules;
}

export function markedGrammars(): { grammars: Grammars; marked: MarkedGrammar[] } {
  const sources = readGrammarSources();
  const scopeNames = scopeNamesOf(sources);
  const grammars: Grammars = new Map();
  const marked: MarkedGrammar[] = [];
  for (const { name, file, source } of sources) {
    const processor = new TmLanguageProcessor(source, scopeNames, file);
    processor.process();
    const { tmLanguage, paths } = processor;
    // Marked before the redundant rules are removed, so a rule an earlier rule
    // always shadows is still listed as never reached
    const rules = markRules(tmLanguage, name, paths);
    processor.removeRedundantRules();
    marked.push({ file, tmLanguage, paths, rules });
    grammars.set(tmLanguage.scopeName, textmate.parseRawGrammar(JSON.stringify(tmLanguage), `${name}.tmLanguage.json`));
  }
  return { grammars, marked };
}

// The marked rules that tokens went through
export function rulesReachedBy(tokens: textmate.IToken[][]): Set<string> {
  const reached = new Set<string>();
  for (const line of tokens) {
    for (const token of line) {
      token.scopes.filter((scope) => scope.startsWith(markerPrefix)).forEach((scope) => reached.add(scope));
    }
  }
  return reached;
}
