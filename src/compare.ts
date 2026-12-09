// Lists every token of the tests whose scopes differ between the grammars of a
// git ref and the grammars of this tree. The tests check only the tokens they
// assert, and a change to a shared rule moves tokens no test asserts.
//
// Usage: ts-node src/compare.ts [ref] [--max-entries N]
// The ref defaults to where this branch left origin/main. Build this tree
// first; the ref is built here, with its own build code.
import { execFileSync, spawnSync } from "child_process";
import * as fs from "fs";
import * as os from "os";
import * as path from "path";
import * as oniguruma from "vscode-oniguruma";
import * as textmate from "vscode-textmate";

type Grammars = Map<string, textmate.IRawGrammar>;

interface Change {
  line: number;
  text: string;
  base: string[];
  head: string[];
}

// What one test file gives: the tokens that changed, or why it was skipped
interface FileResult {
  file: string;
  changes: Change[];
  missing?: string;
}

// The header and the assertion lines, as vscode-tmgrammar-test reads them
// (dist/unit/parsing.js), so a line here has the scopes a test asserts.
const headerPattern = /^(\S+)\s+SYNTAX\s+TEST\s+"([^"]+)"/;
const assertionPattern = /^\s*(\^|<~*-+)/;

function git(args: string[]): string {
  return execFileSync("git", args, { encoding: "utf8" }).trim();
}

function parseArguments(args: string[]): { ref: string; label: string; maxEntries: number } {
  let ref: string | undefined;
  let maxEntries = Infinity;
  for (let i = 0; i < args.length; i++) {
    if (args[i] === "--max-entries") {
      maxEntries = Number(args[++i]);
      if (!Number.isInteger(maxEntries) || maxEntries < 0) {
        throw new Error("--max-entries takes a whole number");
      }
    } else if (ref === undefined) {
      ref = args[i];
    } else {
      throw new Error(`Unexpected argument ${args[i]}`);
    }
  }
  if (ref === undefined) {
    return { ref: git(["merge-base", "HEAD", "origin/main"]), label: "where this branch left origin/main", maxEntries };
  }
  return { ref, label: ref, maxEntries };
}

function buildIn(directory: string): void {
  const tsNode = require.resolve("ts-node/dist/bin.js");
  const { status } = spawnSync(process.execPath, [tsNode, "src/index.ts"], {
    cwd: directory,
    stdio: ["ignore", process.stderr, process.stderr],
  });
  if (status !== 0) {
    throw new Error(`The grammar build failed in ${directory}`);
  }
}

function readGrammars(directory: string): Grammars {
  const grammars: Grammars = new Map();
  const syntaxes = path.join(directory, "syntaxes");
  for (const name of fs.readdirSync(syntaxes)) {
    if (name.endsWith(".tmLanguage.json")) {
      const file = path.join(syntaxes, name);
      const grammar = textmate.parseRawGrammar(fs.readFileSync(file, "utf8"), file);
      grammars.set(grammar.scopeName, grammar);
    }
  }
  return grammars;
}

// Writes the ref's build code and grammar sources to a temporary directory,
// builds them there, and reads the grammars that build wrote.
function grammarsAt(sha: string): Grammars {
  const directory = fs.mkdtempSync(path.join(os.tmpdir(), "compare-"));
  const modules = path.join(directory, "node_modules");
  try {
    const files = git(["ls-tree", "-r", "-z", "--name-only", sha, "--", "src", "syntaxes", "package.json"]);
    for (const file of files.split("\0").filter(Boolean)) {
      const target = path.join(directory, file);
      fs.mkdirSync(path.dirname(target), { recursive: true });
      fs.writeFileSync(target, execFileSync("git", ["show", `${sha}:${file}`]));
    }
    fs.symlinkSync(path.resolve("node_modules"), modules, "junction");
    buildIn(directory);
    return readGrammars(directory);
  } finally {
    if (fs.existsSync(modules)) {
      fs.unlinkSync(modules);
    }
    fs.rmSync(directory, { recursive: true, force: true });
  }
}

function testFiles(directory: string): string[] {
  return fs.readdirSync(directory, { withFileTypes: true }).flatMap((entry) => {
    const file = path.join(directory, entry.name);
    if (entry.isDirectory()) {
      return testFiles(file);
    }
    return /\.(sv|map)$/.test(entry.name) ? [file] : [];
  });
}

async function loadOniguruma(): Promise<textmate.IOnigLib> {
  const wasm = fs.readFileSync(require.resolve("vscode-oniguruma/release/onig.wasm"));
  await oniguruma.loadWASM(wasm.buffer.slice(wasm.byteOffset, wasm.byteOffset + wasm.byteLength));
  return {
    createOnigScanner: (patterns) => new oniguruma.OnigScanner(patterns),
    createOnigString: (text) => new oniguruma.OnigString(text),
  };
}

// The grammars one side of the comparison has, and a registry to load them
interface Side {
  label: string;
  grammars: Grammars;
  registry: textmate.Registry;
}

function sideOf(label: string, grammars: Grammars, onigLib: Promise<textmate.IOnigLib>): Side {
  const registry = new textmate.Registry({
    onigLib,
    loadGrammar: async (scopeName) => grammars.get(scopeName) ?? null,
  });
  return { label, grammars, registry };
}

// The registry throws for a scope its loader does not have, so ask first
async function grammarOf(side: Side, scopeName: string): Promise<textmate.IGrammar | null> {
  return side.grammars.has(scopeName) ? side.registry.loadGrammar(scopeName) : null;
}

// The scope stack of every character of every line, the lines given in order.
function scopesOf(grammar: textmate.IGrammar, lines: string[]): string[][][] {
  let state = textmate.INITIAL;
  return lines.map((line) => {
    const result = grammar.tokenizeLine(line, state);
    state = result.ruleStack;
    const scopes: string[][] = [];
    for (const token of result.tokens) {
      for (let i = token.startIndex; i < Math.min(token.endIndex, line.length); i++) {
        scopes[i] = token.scopes;
      }
    }
    return scopes;
  });
}

// Each run of non-space characters over which both stacks stay the same and
// differ from each other.
function changesOnLine(line: number, text: string, base: string[][], head: string[][]): Change[] {
  const changes: Change[] = [];
  let run: { start: number; base: string; head: string } | undefined;
  for (let i = 0; i <= text.length; i++) {
    const baseKey = base[i]?.join(" ");
    const headKey = head[i]?.join(" ");
    const differs = i < text.length && !/\s/.test(text[i]) && baseKey !== headKey;
    if (run !== undefined && (!differs || baseKey !== run.base || headKey !== run.head)) {
      changes.push({ line, text: text.slice(run.start, i), base: base[run.start], head: head[run.start] });
      run = undefined;
    }
    if (differs && run === undefined) {
      run = { start: i, base: baseKey, head: headKey };
    }
  }
  return changes;
}

async function compareFile(file: string, base: Side, head: Side): Promise<FileResult> {
  const lines = fs.readFileSync(file, "utf8").split(/\r?\n/);
  const header = headerPattern.exec(lines[0]);
  if (header === null) {
    throw new Error(`${file} has no SYNTAX TEST header`);
  }
  const [, comment, scopeName] = header;
  const baseGrammar = await grammarOf(base, scopeName);
  const headGrammar = await grammarOf(head, scopeName);
  if (baseGrammar === null || headGrammar === null) {
    return { file, changes: [], missing: `${(baseGrammar === null ? base : head).label} has no grammar for ${scopeName}` };
  }
  const kept = lines
    .map((text, index) => ({ text, line: index + 1 }))
    .filter(({ text }) => !(text.startsWith(comment) && assertionPattern.test(text.slice(comment.length))));
  const texts = kept.map(({ text }) => text);
  const baseScopes = scopesOf(baseGrammar, texts);
  const headScopes = scopesOf(headGrammar, texts);
  const changes = kept.flatMap(({ text, line }, i) => changesOnLine(line, text, baseScopes[i], headScopes[i]));
  return { file, changes };
}

function print(results: FileResult[], maxEntries: number): void {
  const changes = results.flatMap(({ file, changes }) => changes.map((change) => ({ file, ...change })));
  for (const { file, missing } of results) {
    if (missing !== undefined) {
      console.log(`${file}: ${missing}`);
    }
  }
  for (const change of changes.slice(0, maxEntries)) {
    // Each stack from the last scope the two share, which is never past the root
    let shared = 0;
    while (shared < change.base.length - 1 && change.base[shared + 1] === change.head[shared + 1]) {
      shared++;
    }
    console.log(`${change.file}:${change.line}  ${change.text}`);
    console.log(`  - ${change.base.slice(shared).join(" ")}`);
    console.log(`  + ${change.head.slice(shared).join(" ")}`);
  }
  if (changes.length > maxEntries) {
    console.log(`... ${changes.length - maxEntries} more; run npm run compare for all of them`);
  }
  const files = new Set(changes.map((change) => change.file)).size;
  console.log(changes.length === 0 ? "No scope changed" : `${changes.length} tokens changed in ${files} files`);
}

async function main(): Promise<void> {
  const { ref, label, maxEntries } = parseArguments(process.argv.slice(2));
  const sha = git(["rev-parse", "--short", `${ref}^{commit}`]);
  const onigLib = loadOniguruma();
  const base = sideOf(sha, grammarsAt(sha), onigLib);
  const head = sideOf("this tree", readGrammars("."), onigLib);
  const files = testFiles("tests")
    .map((file) => file.split(path.sep).join("/"))
    .sort();

  const results: FileResult[] = [];
  for (const file of files) {
    results.push(await compareFile(file, base, head));
  }
  console.log(`Scopes that differ from ${label} (${sha}) to this tree`);
  print(results, maxEntries);
}

main().catch((error: Error) => {
  console.error(error.message);
  process.exitCode = 1;
});
