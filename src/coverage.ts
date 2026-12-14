// Lists the rules of each grammar that no test reaches, the grammar's code
// coverage. Each test that asserts something is tokenized with grammars whose
// rules each give a scope of their own, and a rule whose scope no token
// carries is listed by where it is written in the YAML.
//
// A rule listed here is untested, or can never match because the rules tried
// before it at the same position always win. A match rule that matches only an
// empty string gives no token, so it is listed even where it matches. Either
// way no test shows what text the rule reads, so a listed rule fails the run.
//
// A test with no assertion passes on any grammar, so a rule only it reaches is
// not tested. Such a test fails the run too, listed by its file. A test that
// asserts only which scopes a token lacks still asserts.
//
// Usage: ts-node src/coverage.ts
import { markedGrammars, rulesReachedBy } from "./markedGrammars";
import { loadOniguruma } from "./oniguruma";
import { grammarLoaderOf, readTestCode, testFiles, tokensOf } from "./testTokens";

async function main(): Promise<void> {
  const onigLib = loadOniguruma();
  await onigLib;
  const { grammars, marked } = markedGrammars();
  const loadGrammar = grammarLoaderOf(grammars, onigLib);
  const reached = new Set<string>();
  const unasserted: string[] = [];
  for (const file of testFiles()) {
    const { scopeName, lines, assertions } = readTestCode(file);
    if (assertions === 0) {
      unasserted.push(file);
      continue;
    }
    const grammar = await loadGrammar(scopeName);
    if (grammar === null) {
      throw new Error(`${file} names ${scopeName}, which no grammar here has`);
    }
    rulesReachedBy(tokensOf(grammar, lines.map(({ text }) => text))).forEach((rule) => reached.add(rule));
  }

  if (unasserted.length > 0) {
    console.log("Tests that assert nothing");
    for (const file of unasserted) {
      console.log(`  ${file}`);
    }
    process.exitCode = 1;
  }

  for (const { file, rules } of marked) {
    const unreached = [...rules].filter(([marker]) => !reached.has(marker));
    console.log(`${file}: ${rules.size - unreached.length} of ${rules.size} rules reached`);
    for (const [, path] of unreached) {
      console.log(`  ${path}`);
    }
    if (unreached.length > 0) process.exitCode = 1;
  }
}

main().catch((error: Error) => {
  console.error(error.message);
  process.exitCode = 1;
});
