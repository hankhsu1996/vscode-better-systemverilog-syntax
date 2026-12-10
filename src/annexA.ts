// Writes the list of the productions of Annex A from a copy of IEEE 1800, so
// the build can check that the grammar accounts for every one. The standard
// is licensed per user, so only the names are written, and each maintainer
// runs this on their own copy. `git diff` then shows what a new revision of
// the standard renamed, added or removed.
//
// Usage: ts-node src/annexA.ts <the standard as a PDF>
// Needs pdftotext, from poppler.
import { execFileSync } from "child_process";
import { ProductionList, productionListFile, writeProductionList } from "./productions";

// A subclause with a number of two levels or more, such as "A.1.2 Title".
// A.1 and A.10 hold no productions of their own.
const subclauseTitle = /^(A\.\d+(?:\.\d+)+) (.+)$/;

// A production's name where it is defined, and a footnote number glued on, as
// in "bind_directive4 ::=". The standard writes "::=" with a space in it once,
// and ":=" once.
const definition = /^\s*(\$?[a-z][a-z0-9_]*?)(\d+(?:,\d+)*)?\s*:(?::\s*)?=/;

// The lines a page adds around Annex A's text
const pageFurniture =
  /^\s*(?:\d+|Copyright.*|Authorized licensed use limited to:.*|Downloaded .*|on .* rights reserved\.|at \d\d:\d\d:\d\d UTC from IEEE Xplore\..*|IEEE Std 1800-\d{4}|IEEE Standard for SystemVerilog.*)\s*$/;

function textOf(pdf: string): string {
  return execFileSync("pdftotext", ["-layout", pdf, "-"], { encoding: "utf8", maxBuffer: 1 << 30 });
}

function annexA(text: string): string[] {
  const lines = text.split("\n").map((line) => line.trimEnd());
  // The table of contents names the annex on a line with more after it
  const start = lines.indexOf("Annex A");
  const end = lines.indexOf("Annex B", start);
  if (start < 0 || end < 0) {
    throw new Error("the text has no line that is only \"Annex A\", or none that is only \"Annex B\" after it");
  }
  return lines.slice(start, end).filter((line) => !pageFurniture.test(line));
}

function productionsOf(lines: string[]): Record<string, string[]> {
  const words = new Map<string, number>();
  for (const word of lines.join("\n").match(/\$?[a-z][a-z0-9_]*/g) ?? []) {
    words.set(word, (words.get(word) ?? 0) + 1);
  }
  const subclauses: Record<string, string[]> = {};
  let current: string[] | undefined;
  for (const line of lines) {
    const title = subclauseTitle.exec(line);
    if (title) {
      current = subclauses[`${title[1]} ${title[2].trim()}`] = [];
      continue;
    }
    const defined = definition.exec(line);
    if (!defined || current === undefined) continue;
    // A name may end in a digit, as strength0 does. A footnote number is one
    // the name is never written with anywhere else.
    const [, name, footnotes] = defined;
    const withDigits = footnotes === undefined ? name : name + footnotes.split(",")[0];
    current.push((words.get(withDigits) ?? 0) > 1 ? withDigits : name);
  }
  return Object.fromEntries(Object.entries(subclauses).filter(([, productions]) => productions.length > 0));
}

// The revision the text is of. It names earlier revisions too, but its own
// stands at the head of every page.
function standardOf(text: string): string {
  const count = new Map<string, number>();
  for (const named of text.match(/IEEE Std 1800-\d{4}/g) ?? []) {
    count.set(named, (count.get(named) ?? 0) + 1);
  }
  const [mostNamed] = [...count].sort(([, a], [, b]) => b - a);
  if (mostNamed === undefined) {
    throw new Error("the text does not name IEEE Std 1800");
  }
  return mostNamed[0];
}

function main(): void {
  const [pdf] = process.argv.slice(2);
  if (pdf === undefined) {
    throw new Error("usage: npm run annex-a -- <the standard as a PDF>");
  }
  const text = textOf(pdf);
  const list: ProductionList = { standard: standardOf(text), subclauses: productionsOf(annexA(text)) };
  const defined = Object.values(list.subclauses).flat();
  const twice = defined.filter((name, index) => defined.indexOf(name) !== index);
  if (twice.length > 0) {
    throw new Error(`Annex A defines ${twice.join(", ")} more than once`);
  }
  writeProductionList(list);
  console.log(
    `${productionListFile}: ${defined.length} productions in ${Object.keys(list.subclauses).length} subclauses`
  );
}

try {
  main();
} catch (error) {
  console.error((error as Error).message);
  process.exitCode = 1;
}
