# Change Log

All notable changes to the "Better SystemVerilog Syntax" extension will be documented in this file.

Check [Keep a Changelog](http://keepachangelog.com/) for recommendations on how to structure this file.

## [Unreleased]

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

- Fix a call after a keyword, as in `return f(n)` or `else retry()`, missing the scope `meta.tf-call.sv` that every other call has (#146)
- Fix a macro call whose arguments hold `)` followed by `(`, as in `` `uvm_error("ID", $sformatf("got (%0d) (%0d)", a, b)) ``, highlighting its arguments as part of the macro name, which left the rest of the line wrong (#144)
- Fix code after `randomize() with { ... }` going unhighlighted when the closing brace is followed by a space or a line break, as in `if (obj.randomize() with { ... } == 1)`
- Fix `specparam PATHPULSE$ = (1, 2) ;` with a space before the semicolon leaving the rest of the specify block unhighlighted
- Fix `genvar` in `for (genvar i = 0; ...)` being highlighted as a type, unlike `genvar` in a genvar declaration
- Fix an instance whose module name stands alone on its line, as in `child` followed by `#(.WIDTH (4)) u_child (.clk (clk));` on the next lines, being read as a variable, a delay and a function call. This covers modules, interfaces, programs and checkers, in a module, a generate block and a `bind` directive. An instance in an interface or a program body also no longer reads its name as a function call when it stands on one line (#151)
- Fix a name in the text of a macro being highlighted as a variable where it calls a subroutine, names a package, or is the type of a declaration or an instance, as in `` `define REPORT(id) report(id); ``. This covers the calls in the macros of UVM, such as the call to `uvm_report_info` in `uvm_info` (#152)
- Fix the list of formal arguments of a macro ending at the first `)`, as in `` `define F(a=f(1), b) ``, and its default text highlighting every name as a variable. A parenthesis after white space after the name, as in `` `define SUM (a + b) ``, now starts the macro text, since 22.5.1 allows the list only right after the name. A macro whose name is an escaped identifier, as in `` `define \m$ (a) a ``, is now highlighted as a macro where it is defined, used, and named by `` `undef ``, `` `ifdef ``, `` `ifndef `` and `` `elsif `` (#164)
- Fix a statement such as `if`, `case`, `for`, `while`, `wait` or `assert` leaving the code after it unhighlighted when its parenthesis starts on the next line. This covers the same keywords in generate blocks, properties, covergroups, constraints, randsequence and specify blocks, and the system timing checks such as `$setup`
- Fix a property's own `if`, `else` and `case` ending the parenthesis around it early, as in `assert property (a |-> if (b) c else d)`
- Fix `@@(begin f)` and `@@(end f)` in a covergroup losing the highlighting of `begin`, `end` and the closing parenthesis
- Fix an escaped name that spells a keyword, such as `\begin`, `\if` or `\endmodule`, being highlighted as that keyword, which could leave the rest of the file unhighlighted. Thanks to @PandaHUN777 (#63)
- Fix an escaped C name in a DPI import or export, as in `import "DPI-C" \wire = function int f(int x);`, being highlighted as the name of the SystemVerilog function. Thanks to @whiteepronx (#154)
- Fix a name that contains `$`, such as `count$`, `go$if` or `end$`, being split in two or read as a keyword, which could end a block early. Thanks to @whiteepronx (#64)
- Fix an array of instances without parameter values, such as `child u [1:0] (.a(x));`, being highlighted as a variable, with its ports as an expression (#137)
- Fix the `,` between two instances that give parameter values, as in `bus_if #(32) a(), b();`, not being highlighted
- Fix the `.*` that takes the ports of an extern declaration, as in `module m (.*);`, being highlighted as a named port
- Fix the value of a port in a header, as in `input int a = 1`, taking in the next port when it is left without its `,`
- Fix `var` after a port direction, as in `input var logic a`, being highlighted as the name of an interface. Thanks to @whiteepronx (#87)
- Fix the `/` in `timeunit 1ns / 1ps` not being highlighted. Thanks to @whiteepronx (#66)
- Fix a `timeunit` or `timeprecision` left without its `;` leaving the rest of the file unhighlighted
- Fix the `*` in `import pkg::*;`, `export pkg::*;` and `export *::*;` not being highlighted as a wildcard
- Fix the `*` in a select such as `mem[i * 4]` being highlighted as a wildcard, and the `*` and `+` of `##[*]` and `##[+]` being highlighted as arithmetic
- Fix an item of a case generate construct without `begin`, such as `0: sub u0 (.a(d));`, being highlighted as a statement, with the instance name as a function and a parameter override as a delay (#51)
- Fix a variable of a parameterized type in a generate block, such as `c #(4) v = 1;`, being highlighted as an instance, which left `= 1` unhighlighted
- Fix `assign #(1) y = a;` and a gate with a delay, such as `and #(1) g (o, a, b);`, being highlighted as an instance of a module named by the keyword
- Fix a class scope with parameters at the start of a statement or a declaration, such as `uvm_config_db#(virtual bus_if)::set(...);`, being highlighted as an instance, and the `::` of a nested class after `extends`, such as `extends c #(8)::inner`, not being highlighted (#103)
- Fix `constraint` and its name not being highlighted in `extern static constraint c;`, also at the top level of a file or in a macro (#93)
- Fix a constraint prototype whose name or `;` is on a later line, or after a comment, taking in the rest of the class
- Fix the qualifiers of an extern method, such as `pure` in `extern pure virtual function` or `static` in `extern static function` at the top level of a file, not being highlighted
- Fix `protected`, `local` or `static` after `virtual`, as in `virtual protected function`, being highlighted as a type
- Fix the parameter values of a virtual interface type, as in `virtual bus_if #(8) v;`, being highlighted as a delay
- Fix the constraint block of `randomize() with (x) { ... }` being highlighted as a concatenation
- Fix a `//` comment that ends in `)` or `}` ending a construct whose group starts on the next line, such as the weights of `dist`
- Fix a construct whose words are split by a line break or a comment being highlighted as another construct, such as `assert` and `property` on two lines, `default clocking cb` with its `;` on the next line, or `extern` and `static constraint` on two lines (#67, #79, #107)
- Fix the strength keyword in `pullup (pull1)` and `pulldown (pull0)` getting a different scope than in the strength of a gate (#94)
- Fix a macro whose text opens something it does not close, such as `` `define START begin `` or `` `define CALL f(a, ``, leaving the rest of the file unhighlighted (#106)
- Fix the file name of an include in angle brackets, such as `` `include <defs.svh> ``, being highlighted as operators and names, and a comment after the file name being highlighted as a second file name (#83)
- Fix the dot of an interface port in a specify path, such as `(itf.a => y) = 1;`, not being highlighted (#84)
- Fix the bins of a coverpoint, in the braces after its expression, being highlighted as a concatenation (#100)
- Fix a coverpoint whose expression holds `::` or a `? :` condition, such as `coverpoint pkg::v { ... }`, leaving the rest of the covergroup unhighlighted
- Fix the tolerance operators in a value range, such as `[10 +/- 2]` and `[10 +%- 5]`, being highlighted as arithmetic
- Fix the arguments of a property or a sequence, such as `assert property (p_hold(a, b |-> c));`, losing the highlighting of `|->`, `##` and `[*2]`
- Fix `property` and `sequence` as the type of a port of a property or a sequence being highlighted as a type name
- Fix the interface of a port such as `bus_if.master m` being highlighted as a type and not as an interface
- Fix the module after `bind`, as in `bind cpu cpu_props u1 (.a(x));` or `bind blk_m : u1, u2 chk c1 (...);`, being highlighted as a variable, and the colon and the instances after the first not being highlighted
- Fix `$unit` and `$root` at the start of a statement being highlighted as a system function
- Fix `static` in `ref static`, a port passed by reference, not being highlighted
- Fix the `=` after the C name of an imported subroutine, as in `import "DPI-C" c_add = function int add(int a);`, not being highlighted
- Fix a name in the value of a constant class property, as in `const int b = k + 1;`, or in the default value of a structure member, as in `int addr = w + 1;`, not being highlighted as a constant
- Fix a string in a macro, `` `"...`" ``, that a backslash continues on the next line ending at the line break
- Fix `repeat` in an assignment that waits for repeated events, as in `a = repeat (3) @(clk) b;` or `a <= repeat (2) @(posedge clk) b;`, being highlighted as a loop, which left the rest of the assignment outside it (#116)
- Fix an item left without its `;`, such as `int g = 1`, `parameter int P = 1`, `typedef int t`, an instance or an `import`, taking in an item after it that starts with a keyword such as `always_comb`, `initial` or `typedef` (#120)
- Fix the pattern of a `case ... matches` item, such as `.n` in `tagged Valid .n :` or `.*`, being highlighted as a member access and a multiplication, and a `<=` in a case item, such as `a <= b: ...`, being highlighted as an assignment (#117)
- Fix a value range in a `case ... inside` item, such as `[5:6]`, being highlighted as a dimension
- Fix the `;` that ends the header of a function, as in `function int f;`, not being highlighted
- Fix a parenthesis, a brace or a bracket left open, as in `x = (a +`, `f(a,`, `{a,`, `a[1 +`, `if (a &&` or `@(posedge clk`, or the ports of an instance, taking in an item after it that starts with a keyword such as `always_comb` or `initial` (#118)
- Fix a parenthesis in an expression reading module items, such as `always`, `function` or `class`, as if it were macro text (#118)
- Fix a user type followed by a packed dimension, as in `word [3:0] w;` or `input pkg::word [3:0] a`, being highlighted as a variable
- Fix a type parameter reading differently after `parameter` or `localparam` than in a parameter port list, and `enum`, `struct` or `class` after its `type`, as in `parameter type enum E`, not being highlighted. Its scope is now `meta.type-parameter-declaration.sv`, and the `#` before the list is no longer scoped as a parenthesis (#128)
- Fix the scope of a construct such as a parenthesis, a call, a concatenation or a `begin ... end` block covering the white space after it (#129)
- Fix an `interface` left alone, or an interface left without its `endinterface`, taking in the rest of the file (#136)
- Fix a module, package, checker, class, interface class or config left without its closer taking in a design element after it that it cannot hold, such as a module after a package, which left that design element unhighlighted. A header left without its `;`, such as `class c extends base`, no longer reads the name of the next design element as its own (#139)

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
