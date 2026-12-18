// The grammars of a git ref, built by the ref's own build code, for the
// commands that compare that ref with this tree.
import { execFileSync, spawnSync } from "child_process";
import * as fs from "fs";
import * as os from "os";
import * as path from "path";
import * as textmate from "vscode-textmate";
import { Grammars } from "./testTokens";

function git(args: string[]): string {
  return execFileSync("git", args, { encoding: "utf8" }).trim();
}

// The commit to compare with, from the ref given on the command line, which
// defaults to where this branch left origin/main
export function commitToCompare(ref: string | undefined): { sha: string; label: string } {
  const resolved = ref ?? git(["merge-base", "HEAD", "origin/main"]);
  const sha = git(["rev-parse", "--short", `${resolved}^{commit}`]);
  return { sha, label: ref ?? "where this branch left origin/main" };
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

// The built grammars in a checkout's syntaxes folder
export function readGrammars(directory: string): Grammars {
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
export function grammarsAt(sha: string): Grammars {
  const directory = fs.mkdtempSync(path.join(os.tmpdir(), "grammars-"));
  const modules = path.join(directory, "node_modules");
  try {
    const files = git(["ls-tree", "-r", "-z", "--name-only", sha, "--", "src", "syntaxes", "package.json"]);
    for (const file of files.split("\0").filter(Boolean)) {
      const target = path.join(directory, file);
      fs.mkdirSync(path.dirname(target), { recursive: true });
      // Generated grammars can exceed execFileSync's default output buffer.
      const fd = fs.openSync(target, "w");
      try {
        execFileSync("git", ["show", `${sha}:${file}`], {
          stdio: ["ignore", fd, "pipe"],
        });
      } finally {
        fs.closeSync(fd);
      }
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
