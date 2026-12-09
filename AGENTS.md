# AGENTS.md

This file provides guidance to AI coding agents when working with code in this repository. `CLAUDE.md` is symlinked to this file.

For local/personal notes, use `AGENTS.local.md` (gitignored). `CLAUDE.local.md` is symlinked to it.

## Project Overview

This is a VS Code extension providing TextMate grammar for SystemVerilog syntax highlighting. The grammar is authored in YAML and compiled to JSON for VS Code consumption.

## Build Commands

```bash
# Build the grammar (compiles YAML to JSON)
npm run build

# Run tests (builds first, then runs vscode-tmgrammar-test)
npm run test

# List every test token whose scopes differ from a git ref
# (default: where this branch left origin/main)
npm run compare
npm run compare -- v1.4.0

# Watch mode for development
npm run test-watch

# Package for distribution
npm run package
```

## Architecture

### Grammar Build Pipeline

1. **Source**: two grammars in `syntaxes/`
   - `systemverilog.tmLanguage.yaml` - The main grammar, for SystemVerilog source (`source-text.sv`)
   - `systemverilog-libmap.tmLanguage.yaml` - Library map files, LRM 33.3 (`library-text.sv`)
2. **Build**: `npm run build` runs `src/index.ts` which, for each grammar:
   - Reads the YAML grammar
   - Validates patterns, so every region's bracket end has a fail-safe and every keyword is bounded by `${startOfIdentifier}` and `${endOfIdentifier}`. A regex `\b` does not count `$` as part of a name, so `a$if` would contain the keyword `if`
   - Processes variables (interpolation), failing on an unknown or unclosed `${name}`
   - Rejects `\b`, `\w`, and a lookahead inside a lookbehind in the expanded patterns. Oniguruma accepts the last one but then matches wrongly
   - Prepends `#comment`, `#compiler-directive` and `#git-conflict-marker` to every begin/end region, so a region never includes `#comment` itself
   - Checks that every include resolves
   - Minifies repository names for smaller output
   - Writes the `.tmLanguage.json` beside the YAML

Repository names are minified, so one grammar cannot include a single rule of
another. It can include the other grammar whole, by its scope name, which is how
the library map grammar gets `config`.

### Source Files (`src/`)

- `index.ts` - Entry point for build process
- `tmLanguageProcessor.ts` - Main processor with visitor pattern for traversing grammar
- `types.ts` - TypeScript types for TextMate grammar structures
- `interpolation.ts` - Variable interpolation (e.g., `${identifier}`)
- `includePrepend.ts` - Handles include prepending
- `checker.ts` - Pattern validation
- `minify.ts` - Minifies repository names to reduce file size
- `fileOperations.ts` - YAML/JSON file I/O
- `compare.ts` - Builds a git ref's grammars with that ref's own build code and lists every test token whose scopes differ from this tree's
- `runTests.mjs` - Runs the test suite once; `npm run test-watch` reruns it on each change

### Testing

Tests use `vscode-tmgrammar-test` with annotated `.sv` files in `tests/`, and `.map` files for the library map grammar. The first line of a test names the scope of the grammar it runs against. Test files contain inline annotations that verify scope assignments:

```systemverilog
// SYNTAX TEST "source-text.sv"
  /* multi line comment */
//^^ punctuation.definition.comment.sv
//   ^^^^^^^^^^^^^^^^^^^ comment.block.sv
```

A test checks only the tokens it asserts, and a change to a shared rule moves
tokens no test asserts. `npm run compare` lists every one of them, and CI writes
the same list for each pull request to the job summary of "Compare Scopes".
Read it before calling a grammar change done.

Where a test goes, what its file contains, where its code may come from, and
how it is licensed are in `CONTRIBUTING.md`. Read it before creating or
changing a test. Never copy the header of a neighboring test. Many were
adapted from sv-tests and carry its copyright notice, which does not apply to
code written here. Write the code of a test yourself rather than copying an
example from IEEE 1800.

## Grammar Development

The YAML grammar uses variables for reusable regex patterns (defined at top of file). When adding new syntax rules:

1. Edit `syntaxes/systemverilog.tmLanguage.yaml`
2. Run `npm run test` to build and verify
3. Add test cases in appropriate `tests/chapter-XX/` directory

A change that adds or completes support for a chapter also updates that chapter's
row in the README's Supported Syntax table, which is otherwise never revisited.

Every `include` must name an existing repository entry, or the scope of the
other grammar; the build fails if one
does not. TextMate itself ignores an unresolved include without any error, so a
misspelled name would otherwise disable a rule silently.

## Minimum VS Code Version

`engines.vscode` in `package.json` is the version that introduced the newest
VS Code feature the extension uses. That feature is now
`unbalancedBracketScopes` in `package.json`, which VS Code reads from 1.67 on.
Raise the version only when the extension starts to use a newer feature, to
the version that introduced it, and name the feature in the commit.

## Bug Fix Workflow

When reporting "failing syntax" (incorrect highlighting):
1. Add a test case in the appropriate `tests/chapter-XX/` file demonstrating expected scopes
2. Run `npm run test` to confirm the test fails
3. Fix the grammar in `syntaxes/systemverilog.tmLanguage.yaml`
4. Run `npm run test` to verify the fix

## Git Workflow

Use branch + PR workflow. Direct push to main is disabled.

**Branch prefixes:**
- `feature/` - New syntax support or functionality
- `bugfix/` - Fixes for incorrect highlighting
- `test/` - Adding or updating tests
- `docs/` - Documentation changes
- `chore/` - Dependencies, CI, tooling updates
- `release/` - Version releases

**Commit messages:** Concise summary line in imperative mood (e.g., "Add support for X"). Use `- ` bullet points for details when needed. Keep it brief.

**PR titles:** Same style as commit messages — start with a verb, no prefix/colon (e.g., "Add dark mode support" not "feat: Add dark mode support").

**PR body:** Start with `## Summary`. Add other sections as needed — don't always include a "Test plan" section; only add it when manual testing steps are genuinely needed.

**Merge strategy:** Squash merge. Enable auto-merge when CI is the only gate. Clean up local branches after merge.

## Release Workflow

1. Update version in `package.json`
2. Run `npm install` to sync `package-lock.json`
3. Update `CHANGELOG.md` with release notes
4. Create branch (`release/v1.x.x`) and PR
5. After merge:
   - `git switch main && git pull`
   - `git tag v1.x.x && git push origin v1.x.x`
6. Create GitHub release with .vsix:
   - `npm run package` to build .vsix
   - `gh release create v1.x.x --title "v1.x.x" --notes "..." better-systemverilog-syntax-1.x.x.vsix`
   - Use CHANGELOG format for notes (### Fixed, ### Changed, etc.)
7. Publish to VS Code marketplace: `npm run publish`
