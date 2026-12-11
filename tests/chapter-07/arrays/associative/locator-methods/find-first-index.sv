// SYNTAX TEST "source-text.sv"
//
// Original source code by The SymbiFlow Authors under ISC License.
// Modifications by Shou-Li Hsu under MIT License.
// For full license information, see LICENSE file in the project root.
//
// vscode-tmgrammar-test annotations added by Shou-Li Hsu


/*
:name: array-locator-methods-find-first-index
:description: Test support of array locator methods
:tags: 7.12.1 7.12 7.10
:type: simulation elaboration parsing
*/
module top ();

string s[] = { "hello", "sad", "hello", "world" };
int qi[$];
//     ^ constant.numeric.dollar.sv

initial begin
  qi = s.find_first_index with ( item == "hello" );
//       ^^^^^^^^^^^^^^^^ entity.name.function.sv
//                        ^^^^ keyword.other.with.sv
//                             ^ punctuation.section.group.begin.sv
//                               ^^^^ variable.other.sv
//                                    ^^ keyword.operator.comparison.sv
//                                       ^^^^^^^ string.quoted.double.sv
//                                               ^ punctuation.section.group.end.sv
  $display(":assert: (%d == 1)", qi.size);
  $display(":assert: (%d == 0)", qi[0]);
end

endmodule
