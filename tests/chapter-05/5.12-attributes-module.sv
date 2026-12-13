// SYNTAX TEST "source-text.sv"

(* area_group = 3 *)
//<-------------------- meta.attribute-instance.sv
//<-- punctuation.definition.attribute.begin.sv
// ^^^^^^^^^^ entity.other.attribute-name.sv
//            ^ keyword.operator.assignment.sv
//              ^ constant.numeric.integer.sv
//                ^^ punctuation.definition.attribute.end.sv
module fifo_ctrl(input logic clk);
endmodule

(* keep_hierarchy, area_group = 2 *)
//<------------------------------------ meta.attribute-instance.sv
//<-- punctuation.definition.attribute.begin.sv
// ^^^^^^^^^^^^^^ entity.other.attribute-name.sv
//               ^ punctuation.separator.comma.sv
//                 ^^^^^^^^^^ entity.other.attribute-name.sv
//                            ^ keyword.operator.assignment.sv
//                              ^ constant.numeric.integer.sv
//                                ^^ punctuation.definition.attribute.end.sv
module arbiter(input logic clk);
endmodule

(* black_box *)
//<--------------- meta.attribute-instance.sv
//<-- punctuation.definition.attribute.begin.sv
// ^^^^^^^^^ entity.other.attribute-name.sv
//           ^^ punctuation.definition.attribute.end.sv
module sram_macro(input logic clk);
endmodule
