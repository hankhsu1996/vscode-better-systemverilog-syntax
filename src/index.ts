import * as fs from "fs";
import { readGrammarSources, scopeNamesOf } from "./grammarSources";
import { loadOniguruma } from "./oniguruma";
import { TmLanguageProcessor } from "./tmLanguageProcessor";

async function main(): Promise<void> {
  const grammars = readGrammarSources();
  const scopeNames = scopeNamesOf(grammars);
  await loadOniguruma();
  for (const { file, source } of grammars) {
    const processor = new TmLanguageProcessor(source, scopeNames, file);
    processor.process();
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
