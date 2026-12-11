// Real SystemVerilog code to measure the grammar's speed on, by kind of code.
// The project copies no code from other projects, so only where each file is
// published is kept here. Each file is fetched once, at a pinned commit, into
// node_modules/.cache.
import * as fs from "fs";
import * as path from "path";
import { markedGrammars, rulesReachedBy } from "./markedGrammars";
import { loadOniguruma } from "./oniguruma";
import { freshGrammar, readTestCode, systemVerilogScopeName, testFiles, tokensOf } from "./testTokens";

// Files of one repository on GitHub at one commit
interface Published {
  repository: string;
  commit: string;
  paths: string[];
}

export interface CorpusKind {
  name: string;
  // The lines of each file
  files: () => Promise<string[][]>;
}

const cache = path.join("node_modules", ".cache", "better-systemverilog-syntax", "corpus");

const ibex = "lowRISC/ibex";
const ibexCommit = "0c233f54361d769f370889223acc456f2ac19d46";
const uvm = "accellera-official/uvm-core";
const uvmCommit = "78c06547a2a0a29b3dc9dcafae62b75b2ff61544";
const openTitan = "lowRISC/opentitan";
const openTitanCommit = "0e1c0c6a1a6fb596832d490788db218b1d04ee09";

async function fetched({ repository, commit, paths }: Published): Promise<string[][]> {
  const files: string[][] = [];
  for (const file of paths) {
    const local = path.join(cache, repository, commit, file);
    if (!fs.existsSync(local)) {
      const url = `https://raw.githubusercontent.com/${repository}/${commit}/${file}`;
      const response = await fetch(url);
      if (!response.ok) {
        throw new Error(`Fetching ${url} failed: ${response.status} ${response.statusText}`);
      }
      fs.mkdirSync(path.dirname(local), { recursive: true });
      fs.writeFileSync(local, await response.text());
    }
    files.push(fs.readFileSync(local, "utf8").split(/\r?\n/));
  }
  return files;
}

// Few SystemVerilog tests, without their assertion lines, that together reach
// every rule all the tests reach: real code leaves a rule for a rare construct
// unmeasured, and these do not. All the tests take seven times as long and
// reach no more. Each step takes the test that reaches the most rules not yet
// reached for its length, and the steps stop when the tests left add none.
async function tests(): Promise<string[][]> {
  const files = testFiles()
    .map(readTestCode)
    .filter((code) => code.scopeName === systemVerilogScopeName)
    .map((code) => code.lines.map(({ text }) => text));
  const onigLib = loadOniguruma();
  await onigLib;
  const { grammar, dispose } = await freshGrammar(markedGrammars().grammars, onigLib, systemVerilogScopeName);
  const rules = files.map((lines) => rulesReachedBy(tokensOf(grammar, lines)));
  dispose();

  const reached = new Set<string>();
  const chosen: string[][] = [];
  for (;;) {
    const gain = (index: number) => [...rules[index]].filter((rule) => !reached.has(rule)).length;
    const best = files
      .map((lines, index) => ({ lines, index, perLine: gain(index) / lines.length }))
      .reduce((a, b) => (b.perLine > a.perLine ? b : a));
    if (best.perLine === 0) {
      return chosen;
    }
    chosen.push(best.lines);
    rules[best.index].forEach((rule) => reached.add(rule));
  }
}

export const corpus: CorpusKind[] = [
  {
    name: "rtl",
    files: () =>
      fetched({
        repository: ibex,
        commit: ibexCommit,
        paths: ["rtl/ibex_controller.sv"],
      }),
  },
  {
    name: "verification",
    files: () =>
      fetched({
        repository: uvm,
        commit: uvmCommit,
        paths: ["src/reg/uvm_reg.svh"],
      }),
  },
  {
    name: "assertions",
    files: () =>
      fetched({
        repository: openTitan,
        commit: openTitanCommit,
        paths: [
          "hw/ip/tlul/rtl/tlul_assert.sv",
          "hw/ip/prim/fpv/vip/prim_alert_rxtx_async_assert_fpv.sv",
          "hw/ip/prim/fpv/vip/prim_fifo_sync_assert_fpv.sv",
          "hw/top_earlgrey/ip_autogen/pinmux/fpv/vip/pinmux_assert_fpv.sv",
          "hw/ip/prim/rtl/prim_assert.sv",
          "hw/ip/prim/rtl/prim_assert_standard_macros.svh",
        ],
      }),
  },
  {
    name: "generated",
    files: () =>
      fetched({ repository: openTitan, commit: openTitanCommit, paths: ["hw/ip/uart/rtl/uart_reg_top.sv"] }),
  },
  { name: "tests", files: tests },
];

// Files given on the command line, measured as one kind
export function givenFiles(paths: string[]): CorpusKind {
  return {
    name: "given files",
    files: async () => paths.map((file) => fs.readFileSync(file, "utf8").split(/\r?\n/)),
  };
}
