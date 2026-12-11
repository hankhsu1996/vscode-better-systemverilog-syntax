import * as fs from "fs";
import { readGrammarSources, scopeNamesOf } from "./grammarSources";
import { loadOniguruma } from "./oniguruma";
import { checkProductions } from "./productionChecker";
import { readProductionList } from "./productions";
import { TmLanguageProcessor } from "./tmLanguageProcessor";

async function main(): Promise<void> {
  const grammars = readGrammarSources();
  const scopeNames = scopeNamesOf(grammars);
  await loadOniguruma();
  const processors = grammars.map(({ file, source }) => {
    const processor = new TmLanguageProcessor(source, scopeNames, file);
    processor.process();
    return { file, processor };
  });
  checkProductions(readProductionList(), grammars);
  for (const { file, processor } of processors) {
    processor.removeRedundantRules();
    processor.minify();
    fs.writeFileSync(file.replace(/\.yaml$/, ".json"), JSON.stringify(processor.tmLanguage));
  }
}

// A problem in a grammar is reported as its message alone, which names the
// file and the place, since a stack trace through the build says nothing more
main().catch((error: Error) => {
  console.error(error.message);
  process.exitCode = 1;
});
