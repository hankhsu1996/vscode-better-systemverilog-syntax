// Oniguruma, the regex engine VS Code runs grammars with
import * as fs from "fs";
import * as oniguruma from "vscode-oniguruma";
import * as textmate from "vscode-textmate";

export async function loadOniguruma(): Promise<textmate.IOnigLib> {
  const wasm = fs.readFileSync(require.resolve("vscode-oniguruma/release/onig.wasm"));
  await oniguruma.loadWASM(wasm.buffer.slice(wasm.byteOffset, wasm.byteOffset + wasm.byteLength));
  return {
    createOnigScanner: (patterns) => new oniguruma.OnigScanner(patterns),
    createOnigString: (text) => new oniguruma.OnigString(text),
  };
}

export interface Match {
  // The place of the regex that matched in the list given to withScanner
  index: number;
  start: number;
  end: number;
}

// Compiles regexes into one scanner, as TextMate does with a list of rules, and
// hands `use` a function that gives which of them matches first in a line as
// TextMate gives it, which ends in a newline, and where, or undefined where
// none matches. Call it only after loadOniguruma has run.
export function withScanner<T>(regexes: string[], use: (firstMatch: (line: string) => Match | undefined) => T): T {
  const scanner = new oniguruma.OnigScanner(regexes);
  try {
    return use((line) => {
      const text = new oniguruma.OnigString(`${line}\n`);
      const match = scanner.findNextMatchSync(text, 0);
      text.dispose();
      return match === null
        ? undefined
        : { index: match.index, start: match.captureIndices[0].start, end: match.captureIndices[0].end };
    });
  } finally {
    scanner.dispose();
  }
}

// Where a regex first matches in a line, as withScanner says
export function firstMatch(regex: string, line: string): Match | undefined {
  return withScanner([regex], (firstMatchOf) => firstMatchOf(line));
}

// The part of vscode-oniguruma's private binding that gives the error of the
// last regex it compiled
interface OnigBinding {
  UTF8ToString(pointer: number): string;
  _getLastOnigError(): number;
}

function messageAfterCompiling(regex: string): string {
  const scanner = new oniguruma.OnigScanner([regex]);
  const binding = (scanner as unknown as { _onigBinding: OnigBinding })._onigBinding;
  const message = binding.UTF8ToString(binding._getLastOnigError());
  scanner.dispose();
  return message;
}

// What the binding says after an empty regex, which always compiles
let messageWhenCompiled: string | undefined;

// The error Oniguruma gives for a regex, or undefined where it compiles. Call
// it only after loadOniguruma has run. vscode-oniguruma does not refuse a
// regex it cannot compile. It keeps the error and gives a scanner that matches
// the empty string wherever it is tried, with no error anywhere. Its typed
// interface does not give the error, so this reads it from the binding.
export function compileErrorOf(regex: string): string | undefined {
  messageWhenCompiled ??= messageAfterCompiling("");
  const message = messageAfterCompiling(regex);
  return message === messageWhenCompiled ? undefined : message;
}
