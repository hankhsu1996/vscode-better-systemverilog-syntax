// SYNTAX TEST "source-text.sv"

module attributes_case();
  logic [2:0] opcode;
  logic [3:0] alu_sel;
  logic       shift_en;

  always_comb begin
    (* keep = 1 *)
//  ^^^^^^^^^^^^^^ meta.attribute-instance.sv
//  ^^ punctuation.definition.attribute.begin.sv
//     ^^^^ entity.other.attribute-name.sv
//          ^ keyword.operator.assignment.sv
//            ^ constant.numeric.integer.sv
//              ^^ punctuation.definition.attribute.end.sv
    (* mark_debug = 0 *)
//  ^^^^^^^^^^^^^^^^^^^^ meta.attribute-instance.sv
//  ^^ punctuation.definition.attribute.begin.sv
//     ^^^^^^^^^^ entity.other.attribute-name.sv
//                ^ keyword.operator.assignment.sv
//                  ^ constant.numeric.integer.sv
//                    ^^ punctuation.definition.attribute.end.sv
    case (opcode)
      3'd0, 3'd1 : alu_sel = 4'h1;
      3'd4 :       alu_sel = 4'h8;
      default :    alu_sel = 4'h0;
    endcase

    (* onehot = 2, dont_touch *)
//  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.attribute-instance.sv
//  ^^ punctuation.definition.attribute.begin.sv
//     ^^^^^^ entity.other.attribute-name.sv
//            ^ keyword.operator.assignment.sv
//              ^ constant.numeric.integer.sv
//               ^ punctuation.separator.comma.sv
//                 ^^^^^^^^^^ entity.other.attribute-name.sv
//                            ^^ punctuation.definition.attribute.end.sv
    case (alu_sel)
      4'h8 :    shift_en = 1'b1;
      default : shift_en = 1'b0;
    endcase
  end

  always_comb begin
    (* onehot, dont_touch *)
//  ^^^^^^^^^^^^^^^^^^^^^^^^ meta.attribute-instance.sv
//  ^^ punctuation.definition.attribute.begin.sv
//     ^^^^^^ entity.other.attribute-name.sv
//           ^ punctuation.separator.comma.sv
//             ^^^^^^^^^^ entity.other.attribute-name.sv
//                        ^^ punctuation.definition.attribute.end.sv
    case (opcode)
      3'd7 :    shift_en = 1'b1;
      3'd2,
      3'd3 :    shift_en = 1'b0;
      default : shift_en = 1'bx;
    endcase
  end
endmodule
