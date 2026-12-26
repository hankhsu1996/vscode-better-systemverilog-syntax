# AGENTS.md

This file provides guidance to AI coding agents when working with code in this repository. `CLAUDE.md` is symlinked to this file. Personal notes go in `CLAUDE.local.md`, which git ignores.

## Project Overview

A VS Code extension that highlights SystemVerilog with a TextMate grammar. Two grammars are written in YAML in `syntaxes/` and built to JSON beside them by the TypeScript in `src/`.

- `systemverilog.tmLanguage.yaml`, for SystemVerilog source (`source-text.sv`)
- `systemverilog-libmap.tmLanguage.yaml`, for library map files of LRM 33.3 (`library-text.sv`)

The built `.tmLanguage.json` files are committed, since GitHub's Linguist reads a grammar from the repository and runs no build. Linguist compiles every regex with PCRE, which refuses a lookbehind with an alternative that matches text of more than one length, and the build refuses one too. CI fails when the committed files differ from a fresh build, and compiles them with Linguist's own compiler.

## Commands

```bash
npm run build                    # build both grammars, running every check
npm run test                     # build, run every test, then check that every rule is reached and every test asserts
npm run test:syntax              # run every syntax test without building or checking coverage
npm run test:syntax -- --verbose # the same, listing each successful test
npm run test:only <test file>    # build, then run one test
npm run compare                  # list test tokens whose scopes differ from where this branch left origin/main
npm run compare -- v1.4.0        # the same, against any git ref
npm run compare -- --summary-file summary.txt  # also write an aggregated report
npm run coverage                 # list grammar rules that no test reaches, and tests that assert nothing
npm run benchmark -- [ref] [file...]  # time to tokenize real code, against a ref (where this branch left origin/main by default)
npm run profile -- [file...]     # the grammar rules that tokenizing real code spends its time in
npm run annex-a -- <IEEE 1800 PDF>  # rewrite syntaxes/annex-a.yaml (needs pdftotext)
npm run package                  # build the .vsix
```

To see every scope of a probe file, run `npx vscode-tmgrammar-snap -g syntaxes/systemverilog.tmLanguage.json -s source-text.sv <file> -u`. It writes `<file>.snap`.

## Confirming a change

1. `npm run test`. The build refuses a grammar that TextMate would read wrongly or ignore without an error. Each refusal names the repository entry and what to change. The reason for each check is in the comment above it in `src/`. After the tests, `npm run coverage` fails on any rule no test reaches. Such a rule is untested, or shadowed, which means the rules tried before it at the same position always win. Give it a test, make it win, or delete it. Coverage also fails on a test file that holds no assertion, since that file passes on any grammar and a rule it reaches is not tested.
2. `npm run compare`. A test checks only the tokens it asserts, and a change to a shared rule moves tokens no test asserts. Read every token it lists before calling a grammar change done. CI writes an aggregated report to the job summary of "Compare Scopes" when it fits the summary size limit. Both reports are available as workflow artifacts.
3. Commit the built `.tmLanguage.json` files with the YAML they are built from. When a rebase conflicts in them, run `npm run build` and take what it writes.

`vscode-tmgrammar-test` loads the grammars named in the `package.json` of the directory it runs in, and those win over `-g`. Passing `-g` with an older grammar from here still tests this tree's grammar. To watch a test fail on an older grammar, copy the test into a git worktree of that commit and run `npm --prefix <worktree> run test:only <test>`.

## Grammar conventions

The repository takes its names and its order from the formal syntax of IEEE 1800 (Annex A). Every production has exactly one entry. Its name is the production's, with a hyphen for each underscore and without the `$` that starts the name of a system timing check. The entries keep the order in which Annex A defines the productions. The entry holds one of four things.

- The production's rule, where the production changes a scope or where a region opens and closes.
- `readBy`, naming an entry whose rule reads the production wherever it stands. `cell-identifier` holds `readBy: library-identifier`.
- `fragmentOf`, naming an entry whose rule reads the production only together with the text around it. A fragment rule of ANTLR is read the same way, only inside another rule. `quoted-string-item` holds `fragmentOf: quoted-string`, since that rule starts at the quote.
- `unread`, the number of the issue that tracks the production, where no rule reads it yet. No entry holds it now. A production that a new revision of IEEE 1800 adds holds it until a rule reads it.

A rule includes a production by the production's own name, also where its entry holds `readBy`, so the rule reads like Annex A. The build gives TextMate the reader instead. Productions overlap, so a list reaches many rules through more than one include. TextMate would try each copy, so the build writes each list out with every regex once. A production that holds `fragmentOf` or `unread` gets its own rule before anything includes it. An entry that only includes another entry, or that holds the same rule as another, is refused. Productions that TextMate cannot tell apart, because they start with the same token, share one entry such as `loop-generate-construct-or-for-loop`, which reads `loop-generate-construct`.

`syntaxes/annex-a.yaml` lists the productions by subclause, and the build checks the grammars against it. It holds the names alone, since the standard is licensed per user. Run `npm run annex-a` when a new revision of IEEE 1800 comes out. `git diff` then shows what the revision renamed, added or removed, and the build lists every entry that no longer agrees with it.

Some productions are contained in another regex, such as a set of keywords that a region begins with. A regex cannot include a rule, so such a production is an entry that holds a `regex`, a regex production. It is written `${name}` where it is used. Where the production also stands alone, the same entry holds its rule beside the regex, as `lifetime` does. Regex productions may refer to each other in any order.

A rule cannot be told where it is included. Where a position changes how its content reads, the region gives its content a scope with `contentName`. A rule under `injections`, keyed by that scope, then reads the content at any depth. A region whose content is a constant expression gives it `meta.constant-expression.sv`, and the injection for that scope reads a name there as a constant. A name that is a label and not an operand, such as the key of an assignment pattern or the name of an attribute, gets `meta.label.sv`, which the injection leaves alone. The build checks injections as it checks the repository.

A rule reads one token. TextMate matches a regex against one line, and white space, a comment or a line break may stand between any two tokens (5.3, 5.4). A construct whose kind is decided by a later token is therefore a region opened at its first token, and its children read the rest. Its meta scope starts at the token that decides it, so a `static` before `constraint` carries no scope of the constraint. It ends at the region's last token, so the end of a region with a name does not read the white space after it. The build refuses a begin, match or end that reads past its first token or looks ahead past white space. It leaves out a rule that starts at a name, a compiler directive, and the label after the keyword that closes a block. The reason for each is in `src/oneTokenChecker.ts`.

A type name alone on its line starts an instance or a declaration, so `data-declaration-or-module-instantiation` matches it from the start of the line. That match starts before any rule that matches from the name, and it wins over them wherever it is reached. Where a name alone on its line is something else, such as a case label, include `indentation` first.

The variables at the top of the file are the lexical level. They hold the identifiers and keywords of 5.6, A.9.3 and Annex B, and where an identifier starts and ends. They also hold how a region after a keyword ends, and the fail-safe ends. The guesses that tell a type from a variable by its neighbors are variables too. A variable refers only to the variables above it. A keyword is written between `${startOfIdentifier}` and `${endOfIdentifier}`, never `\b`, since `$` is part of a name.

Code left unfinished while it is typed must not take in the rest of the file. Every region therefore ends at any token that closes a block or a bracket. The fail-safe variables hold those ends, and the build refuses a region without one.

A region for a declaration, a directive or a statement ends before its semicolon, and the region around it reads the semicolon. Left without its semicolon while the code is typed, such a region ends at a keyword that starts the next item, which `itemsFailSafe` lists. A keyword that may follow another token, such as `function` after `virtual`, is left out of the list, since a line break may stand between the two. A region cannot tell that a child has read a semicolon, since a lookbehind in its end sees only the line it is tried on. A region that ends at a semicolon, such as the statement of a case item, would run on past a child that read its own. It also cannot tell that a child has read its own closer, such as `endfunction`. It therefore ends before the keyword that opens such a child, and the region around it reads the child.

The text of a macro is any fragment of source and ends at a newline that no backslash continues (22.5.1), so whatever it opens ends there too. The region that holds it has `contextKind: macroText`. The build reads its text with copies of the rules it reaches, in which every region also ends where the macro text ends. A block comment and a triple-quoted string keep their own end, since they may hold newlines inside the macro text.

One grammar cannot include a single rule of another, because repository names are minified. It includes the other grammar whole by its scope name, which is how the library map grammar gets `config`.

A change that adds or completes support for a chapter also updates that chapter's row in the README's Supported Syntax table.

## Tests

Tests are `.sv` files in `tests/`, and `.map` files for the library map grammar, with comment lines that state the expected scope of each token. Where a test goes, what its file contains, where its code may come from, and how it is licensed are in `CONTRIBUTING.md`. Read it before creating or changing a test.

A bug fix starts with a test that fails, and the test is run to see it fail before the grammar changes. Never copy the header of a neighboring test. Many were adapted from sv-tests and carry its copyright notice, which does not apply to code written here.

## Minimum VS Code Version

`engines.vscode` in `package.json` is the version that introduced the newest VS Code feature the extension uses. That feature is now `unbalancedBracketScopes` in `package.json`, which VS Code reads from 1.67 on. Raise it only when the extension starts to use a newer feature, to the version that introduced that feature. Name the feature in the commit.

## Git Workflow

Use a branch and a pull request. Direct push to main is disabled.

Branch prefixes are `feature/` for new syntax or functionality, `bugfix/` for incorrect highlighting, `test/`, `docs/`, `chore/` for dependencies, CI and tooling, and `release/`.

A commit message starts with a concise summary line in imperative mood, such as "Add support for X". Use `- ` bullet points for details when needed.

A PR title has the same style. It starts with a verb and has no prefix, so it reads "Add dark mode support" and never starts with "feat".

A PR body starts with `## Summary`. Add a "Test plan" section only when manual testing steps are needed.

Pull requests are squash merged.
