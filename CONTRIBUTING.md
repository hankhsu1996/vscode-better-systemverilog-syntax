# Contributing

Thank you for helping improve Better SystemVerilog Syntax.

## Reporting a problem

Open an issue with the smallest code that shows the wrong highlighting. Say which part is wrong and what you expected. The Inspect Editor Tokens and Scopes command in VS Code shows the scope of the token under the cursor. If you plan to fix it yourself, say so in the issue.

## Pull requests

1. Change the grammar in `syntaxes/systemverilog.tmLanguage.yaml`. The `.json` file beside it is built from the YAML. Commit it with the YAML, since GitHub reads the grammar from it, and CI fails when it differs from a fresh build. When a rebase conflicts in it, run `npm run build` and take what the build writes.
2. Add a test that fails without your change and passes with it.
3. Run `npm run test`. It builds the grammar and runs every test. The build refuses a rule that TextMate would ignore without an error, and its message names the repository entry and what to change.
4. Run `npm run compare`. It lists every token in the tests whose highlighting your change moves, including tokens no test checks. Each one should be a change you meant. CI posts an aggregated report in the summary of the "Compare Scopes" job. Both aggregated and exhaustive reports are available as workflow artifacts.
5. Leave "Allow edits by maintainers" checked when you open the pull request, so a maintainer can push small fixes to your branch.

The maintainer writes the `CHANGELOG.md` entry and credits you there by your GitHub username, so you do not need to edit it. If you would rather not be named, say so in the pull request.

## Tests

### Running tests

`npm run test` builds the grammars, runs every syntax test, and checks grammar coverage. The syntax test runner prints failure diagnostics and a summary of the results.

To list successful tests as well, run `npm run test:syntax -- --verbose` after building the grammars. To run a single test, use `npm run test:only <test file>`.

### What a test file contains

Each test is a `.sv` file of SystemVerilog code with comment lines that state the expected scope of each token. The first line names the grammar the test runs against, as in this example.

```systemverilog
// SYNTAX TEST "source-text.sv"

// A comment that says what this file tests, if the file name does not.

  module m;
//^^^^^^ storage.type.module.sv
  endmodule
```

A caret marks the column of the line above it, so code that is checked from its first column is indented by two spaces.

A test file needs nothing else at the top.

### Write your own examples

Write the code of a test yourself, based on the syntax that IEEE 1800 defines. Do not copy examples from the standard or from another project. A test that names a section of the standard does not need to reproduce the example printed in that section.

Do not copy the header of a neighboring test either. Many tests were adapted from sv-tests and carry its copyright notice, which does not apply to code you write.

### Where a test goes

```
tests/
├── chapter-XX/
│   ├── {section}--{name}.sv       # tests for one section of IEEE 1800
│   ├── {section}--{name}_N.sv     # more tests for the same section (N = 0, 1, 2...)
│   ├── {section}--{name}_fail.sv  # code that the standard does not allow
│   └── misc.sv                    # patterns from real code that touch this chapter
├── fail-safe/                     # incomplete code, as it is while being typed
└── tooling/                       # editor concerns outside the language, such as git conflict markers
```

A file named after a section tests the syntax of that section, whoever wrote it. A bug report usually goes in the chapter's `misc.sv`. A test for unfinished code goes in `fail-safe/`. It checks the line after the unfinished code, because that is where broken highlighting shows. Library map tests are `.map` files and start with `// SYNTAX TEST "library-text.sv"`.

Some tests adapted from sv-tests have a `-sim` suffix or sit in a subfolder such as `chapter-07/arrays/`. The suffix comes from sv-tests and means nothing here. New tests do not use it.

## Copyright and licensing

Your contribution is licensed under the project's MIT license, as stated in [LICENSE](LICENSE). You keep the copyright in your work.

A copyright notice or an `SPDX-License-Identifier` line in a test file is optional. You may add your own. Keep every notice that is already in a file while the code it covers is still there.

Tests adapted from [sv-tests](https://github.com/chipsalliance/sv-tests) contain code copyrighted by The Symbiflow Authors under the ISC license, whose text is in [LICENSES/ISC.txt](LICENSES/ISC.txt). Changes made to them in this project are licensed under MIT. Each of these tests starts with the lines below, which name both licenses, and keeps them while any of that code is left in it.

```systemverilog
// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT
```
