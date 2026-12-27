# Change Log

All notable changes to the "Better SystemVerilog Syntax" extension will be documented in this file.

Check [Keep a Changelog](http://keepachangelog.com/) for recommendations on how to structure this file.

## [Unreleased]

## [1.5.0] - 2026-12-26

### Added

- Add user-defined primitives (`primitive ... endprimitive`), with their ports, their initial statement and every symbol of a state table. An instance of one may give a strength and a delay, as in `mux2 (strong0, weak1) #5 u0 (y, s, a, b);` (#41)

### Changed

- Lower the minimum VS Code version from 1.75.1 to 1.67.0, the first version that reads `unbalancedBracketScopes`
- Highlight about nine times faster and with half the memory, by giving each place in the grammar every rule it may try once instead of many times (#95)
- Give each operator a scope named by its kind, `keyword.operator.arithmetic.sv`, `logical`, `bitwise`, `bitwise.shift`, `comparison` or `relational`, in place of `keyword.operator.unary.sv` and `keyword.operator.binary.sv`. A `-` or `&` that starts an operand after a line break, a comment, `(`, `{`, `,`, `?` or another operator is no longer highlighted as a binary operator (#112)
- Give every design element and class three scopes, one for the whole declaration, one for its header and one for its items. An interface, for example, gets `meta.interface-declaration.sv`, `meta.interface-header.sv` and `meta.interface-body.sv`. An anonymous program, `program; ... endprogram`, gets `meta.anonymous-program.sv`. The keyword `interface` or `program` stands outside these scopes, since the token after it tells which declaration it starts (#136)
- Give a type the language provides the scope `storage.type.built-in.sv` in place of `entity.name.type.sv`, which now marks only a type the code declares. This covers data types such as `logic`, `int` and `string`, net types such as `wire`, gates such as `and`, and `untyped`. Most themes color the two scopes differently, so these keywords change color (#145)
- Give the name of a text macro the scope `entity.name.function.preprocessor.sv` in place of `meta.preprocessor.macro-name.sv`, which GitHub does not color. This covers the name after `` `define `` and `` `undef ``. It covers the name after `` `ifdef ``, `` `ifndef `` and `` `elsif ``. It also covers a macro where it is used, `` `__FILE__ `` and `` `__LINE__ `` included. The name of every usage now has `meta.preprocessor.text-macro-usage.sv`, which a usage with arguments did not have before (#145)
- End a macro's text at a backslash followed by white space, as 22.5.1 requires. Only a backslash right before the line break continues the text onto the next line (#146)
- Give every instance where an item may stand the scope `meta.data-declaration-or-module-instantiation.sv` in place of `meta.module-instantiation.sv`, and an instance in a `bind` directive `meta.bind-instantiation.sv` (#151)
- Read a name that stands alone on its line where a statement may start as the type of a declaration or an instance, since an item may stand there too. A statement split as `x` followed by `<= a;` on the next line now reads `x` as a type (#151)

### Fixed

- Fix code that is split across lines or left unfinished taking in the rest of the file. A parenthesis may now start on the line after a keyword such as `if`, `for` or `assert`. A line break or a comment may stand between two keywords, as in `default clocking cb` with its `;` on the next line (#67, #79). A construct whose words are split so is no longer read as another construct (#107). An item or a bracket left without its closer no longer takes in what follows, as in `x = (a +` before `always_comb` (#118, #120). A design element left without its closer, such as `class c extends base`, no longer takes in the next one (#136, #139)
- Fix macros in several ways. A macro that opens something it does not close, such as `` `define START begin ``, no longer runs on (#106). A name in the text of a macro now reads as it does outside one, as in the call to `uvm_report_info` in `uvm_info` (#152). The formal arguments may hold parentheses, as in `` `define F(a=f(1), b) ``, and a macro may have an escaped name (#164). A call whose arguments hold `)` and `(` is fixed (#144). A string that a backslash continues and an include in angle brackets are fixed too (#83)
- Fix instances that were read as something else. This covers a module name alone on its line, an array of instances, and the module after `bind` (#137, #151). It also covers an instance in a case generate item (#51). The `,` between two instances and the `.*` of `module m (.*);` are highlighted. A variable of a parameterized type, `assign #(1)` and a gate with a delay are no longer read as instances
- Fix classes, constraints and `randomize`. This covers a class scope with parameters at the start of a statement, as in `uvm_config_db#(virtual bus_if)::set(...)` (#103). It also covers `extern static constraint c;` (#93). The qualifiers of an extern method, `protected` after `virtual`, and the parameters of a virtual interface type are highlighted. The code after `randomize() with { ... }` and its constraint block now read correctly
- Fix assertions, properties and covergroups. A property's own `if` and `case` no longer end its parenthesis early. The arguments of a property keep the highlighting of `|->` and `##`. The bins of a coverpoint, `@@(begin f)` and the tolerance in `[10 +/- 2]` are highlighted (#100)
- Fix names. An escaped name that spells a keyword, such as `\begin`, is no longer read as that keyword. Thanks to @PandaHUN777 (#63). A name that contains `$`, such as `end$`, is no longer split or read as a keyword. An escaped C name in a DPI import is highlighted. Thanks to @whiteepronx (#64, #154). `$unit` and `$root` at the start of a statement are no longer read as system functions
- Fix ports and declarations. `var` after a port direction is no longer read as an interface. Thanks to @whiteepronx (#87). The interface of a port such as `bus_if.master m`, `ref static`, a user type before a packed dimension, and `genvar` in a `for` loop are fixed. A name in the value of a constant class property is a constant. A type parameter reads the same after `parameter` as in a parameter port list (#128)
- Fix operators and punctuation. The `/` in `timeunit 1ns / 1ps` is highlighted. Thanks to @whiteepronx (#66). The `*` of `import pkg::*` is a wildcard, and the `*` of `mem[i * 4]` is arithmetic. The pattern of a `case ... matches` item and a value range in `case ... inside` read correctly (#117). `repeat` in `a = repeat (3) @(clk) b;` is no longer read as a loop (#116)
- Fix smaller scope errors. A call after `return` or `else` gets the scope of a call (#146). The strength in `pullup (pull1)` matches the strength of a gate (#94). The dot of an interface port in a specify path is highlighted (#84). A parenthesis, a call or a block no longer covers the white space after it (#129). The `;` after a function header, the `=` after the C name of an import, and `specparam PATHPULSE$` with a space before `;` are fixed

## [1.4.0] - 2026-10-17

### Fixed

- Fix an anonymous program (`program; ... endprogram`, in a package or at the top level of a file) being highlighted as a variable or as a program without a name, and a half-typed one leaving the rest of the file unhighlighted
- Fix `default clocking cb;` leaving the rest of the module, interface, program or checker unhighlighted
- Fix the encoded data after `` `pragma protect key_block ``, `digest_block` or `data_block` in an encrypted file being read as code, which could leave the rest of the file unhighlighted. The data is now highlighted as one opaque block
- Fix `always`, `always_comb`, `always_latch` and `always_ff` not being highlighted inside a checker, and the variable assigned after `always_ff @(...)` being highlighted as a type
- Fix `extern module`, `extern interface` and `extern program` declarations being read as an extern task or function, leaving their name and ports unhighlighted
- Fix an `extern` task or function prototype left without its `;` leaving the rest of the file unhighlighted
- Fix the range of `eventually [m:n]` being highlighted as a dimension
- Fix `new` not being highlighted in an `extern function new(...)` constructor prototype
- Fix an `extern` or `pure virtual` method prototype in a class or interface class, left without its `;`, leaving the rest of the file unhighlighted

## [1.3.0] - 2026-10-09

### Added

- Add highlighting for library map files (`library`, `include`, `-incdir` and `config`), as the language "SystemVerilog Library Map". A file named `lib.map` is recognized automatically

### Fixed

- Fix an unfinished statement in a `config` (`design`, `instance`, `cell`, `liblist`, `use`) leaving `endconfig` and the code after it unhighlighted
- Fix the cell name in a `use` clause being highlighted as a variable, and not highlighted at all before a parameter override (`use lib.cell #(...)`)

## [1.2.1] - 2026-10-05

### Fixed

- Fix `disable fork` leaving the rest of the enclosing block unhighlighted

## [1.2.0] - 2026-09-11

### Added

- Add the net alias statement (`alias a = b;`), including concatenation and part-select targets
- Add test coverage for assignment patterns and unpacked array concatenation

### Fixed

- Fix `defparam` not being highlighted
- Fix in-line constraints (`randomize() with { ... }`) being highlighted as a concatenation, so `soft`, `->` and the other constraint keywords are now highlighted
- Fix out-of-block constraints (`constraint c::c1 { ... }`) not being highlighted at package and module scope

## [1.1.5] - 2026-07-29

### Fixed

- Fix comment symbols (`//`, `/* */`) inside string literals being highlighted as comments
- Fix a port or parameter connection dropped when a compiler directive (`` `else ``/`` `endif ``) follows a connection with no trailing comma
- Fix a variable name highlighted as a type when it has two or more unpacked dimensions, e.g. `v[int][$]`

## [1.1.4] - 2026-07-18

### Fixed

- Fix the token-paste operator breaking highlighting on uppercase macro arguments, e.g. ``` NAME``_q ```

## [1.1.3] - 2026-07-09

### Fixed

- Fix subroutine call not highlighted after a condition's closing paren, e.g. `if (cond) func();`

## [1.1.2] - 2026-07-08

### Fixed

- Fix casting type keywords (`void`, `bit`, `logic`, `real`, `string`, `signed`, etc.) not highlighted in cast expressions

## [1.1.1] - 2026-06-19

### Fixed

- Fix `with` clause on array methods highlighted as module instantiation in statement position

## [1.1.0] - 2026-02-23

### Added

- Add triple-quoted raw string literals (IEEE 1800-2023)

### Fixed

- Fix bracket colorization inside escaped identifiers

## [1.0.3] - 2025-12-19

### Fixed

- Fix `if` not highlighted as keyword after case item colon
- Fix `return` incorrectly highlighted as type name
- Fix constraint `if-else` with braces not highlighted correctly
- Fix hierarchical identifiers in `solve...before` and `soft` constraints
- Support `inside` and `tagged` keywords in constant expressions (parameter/localparam)

### Changed

- Standardize type scopes to generic `entity.name.type.sv`

## [1.0.2] - 2024-10-26

### Changed

- Fix function syntax highlighting when the name is ending with `_t`.

## [1.0.1] - 2024-10-05

### Changed

- Downgraded required VS Code engine to 1.75.1.

## [1.0.0] - 2024-08-16

### Changed

- Updated dependencies to the latest versions.
- Refined and updated the README to include a table of supported syntax.

### Fixed

- Sorted `package.json` for better readability and organization.

## [0.0.10] - 2024-02-29

### Added

- Added support for system timing checks.
- Added support for specify blocks.
- Added support for modport.
- Added support for config declaration.

## [0.0.9] - 2024-02-23

### Added

- Added support for Git conflict marker syntax.
- Added PatternChecker in TmLanguageProcessor.

### Fixed

- Fixed macro syntax issues.

## [0.0.8] - 2024-02-11

### Added

- Introduced adaptive highlighting for immediate syntax recognition and resilient parsing for error tolerance.
- Added minify support for output JSON files.

## [0.0.7] - 2024-02-10

### Added

- Added support for SystemVerilog LRM chapter 20, 21, 22 syntax.

### Changed

- Refactored main.js to TypeScript with visitor pattern.

## [0.0.6] - 2024-02-09

### Added

- Added support for SystemVerilog LRM chapter 18 syntax.

## [0.0.5] - 2024-02-07

### Added

- Added support for SystemVerilog LRM chapter 16 syntax.

## [0.0.4] - 2024-02-06

### Added

- Added support for SystemVerilog LRM chapter 14, 15, 23, 24, 25, 26 syntaxes.

## [0.0.3] - 2024-02-05

### Added

- Added support for SystemVerilog LRM chapter 7, 8, 9 syntaxes.

## [0.0.2] - 2024-02-03

### Added

- Added support for SystemVerilog LRM chapter 10, 11, 12, 13 syntaxes.

## [0.0.1] - 2024-01-07

### Added

- Initial release of "Better SystemVerilog Syntax" extension with basic syntax highlighting for SystemVerilog.
- Added support for SystemVerilog LRM chapter 5, 6 syntaxes.
