import * as fs from "fs";
import * as jsyaml from "js-yaml";
import { checkNoCommentedOutRule } from "./checker";
import { TmLanguageSource } from "./types";

// Each grammar is authored as syntaxes/<name>.tmLanguage.yaml and built to the
// .json beside it.
const grammarNames = ["systemverilog", "systemverilog-libmap"];

export interface GrammarSource {
  name: string;
  file: string;
  source: TmLanguageSource;
}

export function readGrammarSources(): GrammarSource[] {
  return grammarNames.map((name) => {
    const file = `syntaxes/${name}.tmLanguage.yaml`;
    const text = fs.readFileSync(file, "utf8");
    checkNoCommentedOutRule(text, file);
    return { name, file, source: jsyaml.load(text) as TmLanguageSource };
  });
}

// One grammar may include another by its scope name, so every scope built here
// is known before any grammar is checked.
export function scopeNamesOf(grammars: GrammarSource[]): Set<string> {
  return new Set(grammars.map(({ source }) => source.scopeName));
}
