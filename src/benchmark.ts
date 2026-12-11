// Compares how long the grammars of a git ref and of this tree take to tokenize
// real code, by kind of code, the way VS Code tokenizes a file: line by line,
// each line starting from the state the line before it left.
//
// Each sample runs in a process of its own (src/benchmarkFork.ts), which loads
// one grammar, tokenizes the code once, compiling the regexes it reaches as a
// file being opened does, and then several times more with them compiled. The
// two grammars take turns, so a machine that slows down for a while slows
// both. The fastest time of each side is reported, as the one least disturbed
// by anything else running, with the spread of each side between processes so
// a change smaller than the noise reads as such.
//
// Usage: ts-node src/benchmark.ts [ref] [file...] [--samples N]
// --samples is the number of processes for each grammar, 3 by default.
// The ref defaults to where this branch left origin/main, and given files
// replace the corpus. Build this tree first; the ref is built here.
import { fork } from "child_process";
import * as fs from "fs";
import * as path from "path";
import { CorpusKind, corpus, givenFiles } from "./corpus";
import type { ForkInput, ForkSample } from "./benchmarkFork";
import { commitToCompare, grammarsAt, readGrammars } from "./refGrammars";
import { Grammars } from "./testTokens";

interface Arguments {
  ref: string | undefined;
  files: string[];
  samples: number;
}

function parseArguments(args: string[]): Arguments {
  let ref: string | undefined;
  const files: string[] = [];
  let samples = 3;
  for (let i = 0; i < args.length; i++) {
    if (args[i] === "--samples") {
      samples = Number(args[++i]);
      if (!Number.isInteger(samples) || samples < 1) {
        throw new Error("--samples takes a whole number from 1");
      }
    } else if (fs.existsSync(args[i]) && fs.statSync(args[i]).isFile()) {
      files.push(args[i]);
    } else if (ref === undefined) {
      ref = args[i];
    } else {
      throw new Error(`${args[i]} is neither a file nor the only ref`);
    }
  }
  return { ref, files, samples };
}

// The passes after the first in each process. Measured on the rtl code, they
// get faster for the first few while the JavaScript engine optimizes, and the
// fastest of five varied by 4% between processes where one pass varied by 12%.
const laterPasses = 5;

function sampleInFork(input: ForkInput): Promise<ForkSample> {
  const child = fork(path.join(__dirname, "benchmarkFork.ts"), [], {
    execArgv: ["-r", "ts-node/register/transpile-only"],
  });
  return new Promise((resolve, reject) => {
    child.once("message", (sample: ForkSample) => resolve(sample));
    child.once("exit", (code) => reject(new Error(`A benchmark process exited with ${code} before it reported`)));
    child.send(input);
  });
}

const percent = (fraction: number): string => `${fraction >= 0 ? "+" : ""}${(fraction * 100).toFixed(1)}%`;

// What one side took on one kind: the fastest first pass, and the fastest later
// pass of each process, whose spread is the noise between processes
function summary(samples: ForkSample[]): { firstPass: number; later: number; spread: number } {
  const later = samples.map((sample) => Math.min(...sample.laterPasses));
  const fastest = Math.min(...later);
  return {
    firstPass: Math.min(...samples.map((sample) => sample.firstPass)),
    later: fastest,
    spread: (Math.max(...later) - fastest) / fastest,
  };
}

function row(kind: string, lines: number, samples: ForkSample[][]): string {
  const [base, head] = samples.map(summary);
  const perThousandLines = (milliseconds: number) => ((milliseconds * 1000) / lines).toFixed(0);
  const cells = [
    kind,
    String(lines),
    `${base.firstPass.toFixed(0)} / ${head.firstPass.toFixed(0)}`,
    `${perThousandLines(base.later)} / ${perThousandLines(head.later)}`,
    percent(head.later / base.later - 1),
    `${(base.spread * 100).toFixed(1)}% / ${(head.spread * 100).toFixed(1)}%`,
  ];
  return `| ${cells.join(" | ")} |`;
}

async function main(): Promise<void> {
  const { ref, files, samples } = parseArguments(process.argv.slice(2));
  const kinds: CorpusKind[] = files.length > 0 ? [givenFiles(files)] : corpus;
  const { sha, label } = commitToCompare(ref);
  const sides: Grammars[] = [grammarsAt(sha), readGrammars(".")];
  console.log(`Time to tokenize real code, ${label} (${sha}) / this tree, the fastest of ${samples} processes each`);
  console.log("");
  console.log("| Code | Lines | First pass, ms | Later passes, ms per 1000 lines | Change | Spread |");
  console.log("| --- | ---: | ---: | ---: | ---: | ---: |");
  for (const kind of kinds) {
    const code = await kind.files();
    const lines = code.reduce((sum, file) => sum + file.length, 0);
    const timings: ForkSample[][] = sides.map(() => []);
    for (let sample = 0; sample < samples; sample++) {
      for (const [index, grammars] of sides.entries()) {
        const input = { grammars: [...grammars.values()], files: code, laterPasses };
        timings[index].push(await sampleInFork(input));
      }
    }
    console.log(row(kind.name, lines, timings));
  }
}

main().catch((error: Error) => {
  console.error(error.message);
  process.exitCode = 1;
});
