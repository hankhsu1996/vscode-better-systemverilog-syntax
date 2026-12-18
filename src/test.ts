import { spawn } from "node:child_process";
import { createInterface } from "node:readline";
import { stripVTControlCharacters } from "node:util";

let passed = 0;
let failed = 0;

const start = performance.now();

const args = process.argv.slice(2);
const verbose = args.includes("--verbose");

// Spawn a subprocess to execute the test
const runner = spawn(process.execPath, [
  require.resolve("vscode-tmgrammar-test/dist/unit.js"),
  ...args.filter((arg) => arg !== "--verbose"),
], {
  stdio: ["ignore", "pipe", "inherit"],
});

const output = createInterface({ input: runner.stdout });

output.on("line", (line) => {
  const text = stripVTControlCharacters(line);

  // Test passed indicated by `✓` (`√` on Windows)
  // (We only silence if verbose mode is OFF)
  if (/^[✓√] /.test(text)) {
    passed++;
    if (!verbose) return;
  }

  // Test failure indicated by `✖` (`×` on Windows)
  if (/^[✖×] /.test(text)) {
    failed++;
  }

  console.log(line);
});

runner.on("error", (error) => {
  console.error(error.message);
  process.exitCode = 1;
});

runner.on("close", (code) => {
  const duration = ((performance.now() - start) / 1000).toFixed(2);

  console.log()

  console.log(`\nTest files: ${passed + failed} total, ${passed} passed, ${failed} failed`);
  console.log(`Duration:   ${duration}s`);
  console.log(code === 0 ? "All syntax tests passed." : "Syntax test run failed.");

  process.exitCode = code ?? 1;
});
