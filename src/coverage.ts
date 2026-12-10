// Lists the rules of each grammar that no test reaches, the grammar's code
// coverage. Every match rule and begin/end rule gets a scope of its own, every
// test is tokenized with those grammars, and a rule whose scope no token
// carries is listed by where it is written in the YAML.
//
// A rule listed here is untested, or can never match because the rules tried
// before it at the same position always win. A match rule that matches only an
// empty string gives no token, so it is listed even where it matches.
//
// Usage: ts-node src/coverage.ts
import * as textmate from "vscode-textmate";
import { readGrammarSources, scopeNamesOf } from "./grammarSources";
import { loadOniguruma } from "./oniguruma";
import { TmLanguageProcessor } from "./tmLanguageProcessor";
import { Grammars, grammarLoaderOf, readTestCode, testFiles, tokensOf } from "./testTokens";
import { TmLanguage, isPatternBeginEnd, isPatternMatch } from "./types";
import { PatternPaths, forEachPattern } from "./walk";

const markerPrefix = "coverage.";

// Where each marked rule is written, by its marker scope
type RulePaths = Map<string, string>;

// Adds a marker scope to every match and begin/end rule
function markRules(tmLanguage: TmLanguage, grammarName: string, paths: PatternPaths): RulePaths {
  const rulePaths: RulePaths = new Map();
  forEachPattern(tmLanguage, (pattern, path) => {
    if (!isPatternMatch(pattern) && !isPatternBeginEnd(pattern)) return;
    const marker = `${markerPrefix}${grammarName}.${rulePaths.size}`;
    rulePaths.set(marker, paths.get(pattern) ?? path);
    pattern.name = pattern.name === undefined ? marker : `${pattern.name} ${marker}`;
  });
  return rulePaths;
}

async function main(): Promise<void> {
  const sources = readGrammarSources();
  const scopeNames = scopeNamesOf(sources);
  const onigLib = loadOniguruma();
  await onigLib;
  const grammars: Grammars = new Map();
  const marked: { file: string; rules: RulePaths }[] = [];
  for (const { name, file, source } of sources) {
    const processor = new TmLanguageProcessor(source, scopeNames, file);
    processor.process();
    const { tmLanguage } = processor;
    marked.push({ file, rules: markRules(tmLanguage, name, processor.paths) });
    grammars.set(
      tmLanguage.scopeName,
      textmate.parseRawGrammar(JSON.stringify(tmLanguage), `${name}.tmLanguage.json`)
    );
  }

  const loadGrammar = grammarLoaderOf(grammars, onigLib);
  const reached = new Set<string>();
  for (const file of testFiles()) {
    const { scopeName, lines } = readTestCode(file);
    const grammar = await loadGrammar(scopeName);
    if (grammar === null) {
      throw new Error(`${file} names ${scopeName}, which no grammar here has`);
    }
    for (const tokens of tokensOf(grammar, lines.map(({ text }) => text))) {
      for (const token of tokens) {
        token.scopes.filter((scope) => scope.startsWith(markerPrefix)).forEach((scope) => reached.add(scope));
      }
    }
  }

  for (const { file, rules } of marked) {
    const unreached = [...rules].filter(([marker]) => !reached.has(marker));
    console.log(`${file}: ${rules.size - unreached.length} of ${rules.size} rules reached`);
    for (const [, path] of unreached) {
      console.log(`  ${path}`);
    }
  }
}

main().catch((error: Error) => {
  console.error(error.message);
  process.exitCode = 1;
});
