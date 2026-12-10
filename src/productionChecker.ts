import { GrammarSource } from "./grammarSources";
import { ProductionList, entryNameOf, productionListFile } from "./productions";
import { EntryParts, TmLanguagePattern, isPatternInclude, isPatternPatterns, partsOf, repositoryKeyOf } from "./types";

// Checks that the grammars account for every production of Annex A, so that
// reading a grammar from the top is reading the standard's formal syntax. Each
// production has one entry, in the order the standard defines them. The entry
// holds the production's rule, or a record of the entry that reads it, or of
// the issue that tracks it where nothing does.
//
// A production that highlights exactly like another has no rule of its own, so
// an entry that only includes another, or that holds the same rule as another,
// is refused too.

// Where the list of Annex A puts a production, by the name of its entry
interface Listing {
  production: string;
  subclause: string;
  index: number;
}

export function checkProductions(list: ProductionList, grammars: GrammarSource[]): void {
  const listings = new Map<string, Listing>();
  for (const [title, productions] of Object.entries(list.subclauses)) {
    for (const production of productions) {
      listings.set(entryNameOf(production), { production, subclause: title, index: listings.size });
    }
  }
  const byIndex = [...listings.values()];

  const problems: string[] = [];
  const entryFile = new Map<string, string>();
  for (const { file, source } of grammars) {
    const entries = new Map(Object.entries(source.repository).map(([key, entry]) => [key, partsOf(entry)]));
    const placed: { key: string; index: number }[] = [];
    for (const [key, parts] of entries) {
      const at = `${file}: repository.${key}`;
      const listing = listings.get(key);
      if (listing !== undefined) {
        const other = entryFile.get(key);
        if (other !== undefined) {
          problems.push(`${at} is the entry of ${listing.production}, and so is the one in ${other}`);
        }
        entryFile.set(key, file);
        placed.push({ key, index: listing.index });
      } else if (parts.record !== undefined) {
        problems.push(`${at} is a production record, and Annex A has no production of that name`);
      }
      if (parts.rule !== undefined) {
        problems.push(...onlyIncludeProblems(at, key, parts.rule, listing, entries));
      }
    }
    problems.push(...orderProblems(file, placed, byIndex));
    problems.push(...sameRuleProblems(file, entries, listings));
  }
  for (const [key, { production, subclause }] of listings) {
    if (!entryFile.has(key)) {
      problems.push(
        `${production} (${subclause}) has no entry ${key}; give it its rule, or readBy or fragmentOf naming the entry that reads it, or unread naming the issue that tracks it`
      );
    }
  }
  if (problems.length > 0) {
    throw new Error(`\nThe grammars and ${productionListFile} disagree:\n${problems.map((problem) => `  ${problem}`).join("\n")}`);
  }
}

// The entry another entry only includes
function onlyIncludeOf(rule: TmLanguagePattern): string | undefined {
  const only = isPatternPatterns(rule) && rule.patterns.length === 1 ? rule.patterns[0] : rule;
  return isPatternInclude(only) ? repositoryKeyOf(only.include) : undefined;
}

function onlyIncludeProblems(
  at: string,
  key: string,
  rule: TmLanguagePattern,
  listing: Listing | undefined,
  entries: ReadonlyMap<string, EntryParts>
): string[] {
  const target = onlyIncludeOf(rule);
  if (target === undefined) return [];
  // A record names an entry that holds a rule, so where the target is read by
  // another entry, that entry is the reader
  const record = entries.get(target)?.record;
  const reader = record !== undefined && "readBy" in record ? record.readBy : target;
  return [`${at} only includes #${target}, so it reads exactly as ${reader} does; ${replacementFor(key, reader, listing)}`];
}

// What to write in place of an entry that reads as reader does. A production
// keeps its entry, which the includes of it name. Any other entry goes.
function replacementFor(key: string, reader: string, listing: Listing | undefined): string {
  return listing === undefined
    ? `include #${reader} where this entry is included, and delete it`
    : `make ${key} hold only readBy: ${reader}`;
}

// The entries of one grammar that hold a production's rule or record keep the
// order of Annex A. The ones out of order are those outside the longest run
// that keeps it.
function orderProblems(file: string, placed: { key: string; index: number }[], byIndex: Listing[]): string[] {
  const inOrder = longestIncreasingRun(placed.map(({ index }) => index));
  return placed
    .filter((_, position) => !inOrder.has(position))
    .map(({ key, index }) => {
      const { production, subclause } = byIndex[index];
      const after = index > 0 ? `, after ${byIndex[index - 1].production}` : "";
      return `${file}: repository.${key} is out of order; Annex A defines ${production} in ${subclause}${after}`;
    });
}

// The positions of a longest increasing subsequence of the values
function longestIncreasingRun(values: number[]): Set<number> {
  // tails[length - 1] is the position ending the best run of that length
  const tails: number[] = [];
  const previous: number[] = [];
  values.forEach((value, position) => {
    let low = 0;
    let high = tails.length;
    while (low < high) {
      const middle = (low + high) >> 1;
      if (values[tails[middle]] < value) low = middle + 1;
      else high = middle;
    }
    previous[position] = low > 0 ? tails[low - 1] : -1;
    tails[low] = position;
  });
  const run = new Set<number>();
  for (let position = tails.length > 0 ? tails[tails.length - 1] : -1; position >= 0; position = previous[position]) {
    run.add(position);
  }
  return run;
}

// Two entries that hold the same rule highlight the same way, so one is
// enough. An entry that only includes another is reported as that.
function sameRuleProblems(file: string, entries: Map<string, EntryParts>, listings: Map<string, Listing>): string[] {
  const first = new Map<string, string>();
  const problems: string[] = [];
  for (const [key, { rule }] of entries) {
    if (rule === undefined || onlyIncludeOf(rule) !== undefined) continue;
    const text = canonical(rule);
    const earlier = first.get(text);
    if (earlier === undefined) {
      first.set(text, key);
      continue;
    }
    problems.push(
      `${file}: repository.${key} holds the same rule as repository.${earlier}; ${replacementFor(key, earlier, listings.get(key))}`
    );
  }
  return problems;
}

// JSON with the keys of every object sorted, so the order a rule's keys are
// written in does not make two rules differ
function canonical(value: unknown): string {
  if (Array.isArray(value)) return `[${value.map(canonical).join(",")}]`;
  if (value !== null && typeof value === "object") {
    const fields = Object.keys(value)
      .sort()
      .map((key) => `${JSON.stringify(key)}:${canonical((value as Record<string, unknown>)[key])}`);
    return `{${fields.join(",")}}`;
  }
  return JSON.stringify(value);
}
