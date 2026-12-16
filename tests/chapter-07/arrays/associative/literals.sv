// SYNTAX TEST "source-text.sv"

module associative_literals();

string label [shortint] = '{default: "unnamed"};
//            ^^^^^^^^ storage.type.built-in.sv
//                        ^^ punctuation.section.braces.begin.sv
//                          ^^^^^^^ keyword.other.default.sv
//                                 ^ punctuation.separator.colon.sv
//                                   ^^^^^^^^^ string.quoted.double.sv
//                                            ^ punctuation.section.braces.end.sv

initial begin
  label[5] = "five";
  $display("%s %s", label[5], label[6]);
end

endmodule
