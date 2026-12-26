// Runs vscode-tmgrammar-test and summarizes its results. Successful tests
// are hidden unless --verbose is given. Failure diagnostics are preserved
// along with the exit status of the runner.
//
// Usage: ts-node src/test.ts [--verbose] [runner arguments...]

import { spawn } from "node:child_process";
import { createInterface } from "node:readline";
import { stripVTControlCharacters, styleText } from "node:util";

let passed = 0;
let failed = 0;
let errors = 0;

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

  // Test failure indicated by `✖` (`×` on Windows) + "failed"
  else if (/^[✖×] .+ failed$/.test(text)) {
    failed++;
  }

  // Any other failure indicated by upstream
  else if (/^(?:[✖×]|ERROR) /.test(text)) {
    errors++;
  }

  console.log(line);
});

runner.on("error", (error) => {
  console.error(error.message);
  process.exitCode = 1;
});

// Format the summary *nicely*
runner.on("close", (code) => {
  const duration = ((performance.now() - start) / 1000).toFixed(2);

  const total = passed + failed + errors;
  const width = String(total).length;

  console.log(
    code === 0
      ? styleText("green", "✓ All syntax tests passed.")
      : styleText("red", "✖ Syntax test run failed.")
  );
  console.log();
  console.log(`  Passed    ${styleText("green", String(passed).padStart(width))}`);
  console.log(`  Failed    ${styleText(failed > 0 ? "red" : "gray", String(failed).padStart(width))}`);
  console.log(`  Errors    ${styleText(errors > 0 ? "red" : "gray", String(errors).padStart(width))}`);
  console.log(`  Total     ${String(total).padStart(width)}`);
  console.log();
  console.log(styleText("italic", `  Completed in ${duration}s`));

  process.exitCode = code ?? 1;
});
