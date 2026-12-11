// Times one grammar on one kind of code, in a process of its own, for
// src/benchmark.ts. In one process, a grammar created after another one
// tokenizes the same code several percent faster, whichever of the two runs
// first, so two grammars compared in one process are not compared fairly.
// Each sample therefore starts a fresh process, as JMH forks a fresh JVM for
// each benchmark.
import * as textmate from "vscode-textmate";
import { loadOniguruma } from "./oniguruma";
import { freshGrammar, systemVerilogScopeName, tokensOf } from "./testTokens";

// What the benchmark sends: the grammars of one side, and the code of one
// kind, file by file
export interface ForkInput {
  grammars: textmate.IRawGrammar[];
  files: string[][];
  laterPasses: number;
}

// What it gets back, in milliseconds: the first pass includes loading the
// grammar and compiling every regex the code reaches, and each later pass
// tokenizes the same code again with them compiled
export interface ForkSample {
  firstPass: number;
  laterPasses: number[];
}

function millisecondsToTokenize(grammar: textmate.IGrammar, files: string[][]): number {
  const start = performance.now();
  for (const lines of files) {
    tokensOf(grammar, lines);
  }
  return performance.now() - start;
}

async function sample({ grammars, files, laterPasses }: ForkInput): Promise<ForkSample> {
  const onigLib = loadOniguruma();
  await onigLib;
  const start = performance.now();
  const { grammar } = await freshGrammar(new Map(grammars.map((raw) => [raw.scopeName, raw])), onigLib, systemVerilogScopeName);
  millisecondsToTokenize(grammar, files);
  const firstPass = performance.now() - start;
  return { firstPass, laterPasses: Array.from({ length: laterPasses }, () => millisecondsToTokenize(grammar, files)) };
}

process.once("message", (input: ForkInput) => {
  sample(input).then(
    (result) => process.send?.(result, () => process.exit(0)),
    (error: Error) => {
      console.error(error.message);
      process.exit(1);
    }
  );
});
