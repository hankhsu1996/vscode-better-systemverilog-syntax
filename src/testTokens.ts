// Reads the tests and tokenizes their code the way an editor would, for the
// commands that look at every token rather than only the asserted ones.
import * as fs from "fs";
import * as path from "path";
import * as textmate from "vscode-textmate";

export type Grammars = Map<string, textmate.IRawGrammar>;

// The header and the assertion lines, as vscode-tmgrammar-test reads them
// (dist/unit/parsing.js), so a line here has the scopes a test asserts.
const headerPattern = /^(\S+)\s+SYNTAX\s+TEST\s+"([^"]+)"/;
const assertionPattern = /^\s*(\^|<~*-+)/;

// The code of one test, which is the scope of the grammar it runs against and
// every line that is not an assertion, with its line number in the file
export interface TestCode {
  scopeName: string;
  lines: { text: string; line: number }[];
}

// Every test file under the tests folder, sorted, with "/" separators
export function testFiles(): string[] {
  const walk = (folder: string): string[] =>
    fs.readdirSync(folder, { withFileTypes: true }).flatMap((entry) => {
      const file = path.join(folder, entry.name);
      if (entry.isDirectory()) {
        return walk(file);
      }
      return /\.(sv|map)$/.test(entry.name) ? [file] : [];
    });
  return walk("tests")
    .map((file) => file.split(path.sep).join("/"))
    .sort();
}

export function readTestCode(file: string): TestCode {
  const lines = fs.readFileSync(file, "utf8").split(/\r?\n/);
  const header = headerPattern.exec(lines[0]);
  if (header === null) {
    throw new Error(`${file} has no SYNTAX TEST header`);
  }
  const [, comment, scopeName] = header;
  return {
    scopeName,
    lines: lines
      .map((text, index) => ({ text, line: index + 1 }))
      .filter(({ text }) => !(text.startsWith(comment) && assertionPattern.test(text.slice(comment.length)))),
  };
}

// Loads the grammar of a scope, or gives null where there is none. The
// registry throws for a scope its loader does not have, so it is asked first.
export function grammarLoaderOf(
  grammars: Grammars,
  onigLib: Promise<textmate.IOnigLib>
): (scopeName: string) => Promise<textmate.IGrammar | null> {
  const registry = new textmate.Registry({
    onigLib,
    loadGrammar: async (scopeName) => grammars.get(scopeName) ?? null,
  });
  return async (scopeName) => (grammars.has(scopeName) ? registry.loadGrammar(scopeName) : null);
}

// The tokens of every line, the lines given in order
export function tokensOf(grammar: textmate.IGrammar, lines: string[]): textmate.IToken[][] {
  let state = textmate.INITIAL;
  return lines.map((line) => {
    const result = grammar.tokenizeLine(line, state);
    state = result.ruleStack;
    return result.tokens;
  });
}
