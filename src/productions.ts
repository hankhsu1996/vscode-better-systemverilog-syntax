import * as fs from "fs";
import * as jsyaml from "js-yaml";

// The productions of the formal syntax of IEEE 1800 (Annex A), by subclause,
// in the order the standard defines them. The file holds the names alone,
// since the standard is licensed per user, and `npm run annex-a` writes it
// from a copy of the standard.
export const productionListFile = "syntaxes/annex-a.yaml";

export interface ProductionList {
  // Such as "IEEE Std 1800-2023"
  standard: string;
  // The productions of each subclause, by its number and title, such as
  // "A.1.2 SystemVerilog source text"
  subclauses: Record<string, string[]>;
}

const header = [
  "# The productions of IEEE 1800 Annex A by subclause, in the order the standard",
  "# defines them, without their definitions. Written by `npm run annex-a`; do",
  "# not edit.",
  "",
].join("\n");

export function writeProductionList(list: ProductionList): void {
  fs.writeFileSync(productionListFile, header + jsyaml.dump(list, { lineWidth: -1 }));
}

export function readProductionList(): ProductionList {
  return jsyaml.load(fs.readFileSync(productionListFile, "utf8")) as ProductionList;
}

// The repository entry for a production has the production's name, with a
// hyphen for each underscore. A system timing check's name loses its "$".
export function entryNameOf(production: string): string {
  return production.replace(/^\$/, "").replace(/_/g, "-");
}
