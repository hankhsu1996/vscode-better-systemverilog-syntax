// SYNTAX TEST "source-text.sv"

module bus_bridge (inout wire [3:0] nib_hi, inout wire [15:0] host);

  wire [3:0] nib_lo, probe;
  wire [7:0] lane;
  wire [7:0] rotated;

  // A pin known by three names
  alias scl = i2c_clk = pad_17;
//^^^^^ keyword.control.alias.sv
//      ^^^ variable.other.sv
//          ^ keyword.operator.assignment.sv
//            ^^^^^^^ variable.other.sv
//                    ^ keyword.operator.assignment.sv
//                      ^^^^^^ variable.other.sv
//                            ^ punctuation.terminator.semicolon.sv

  // Part selects on the left
  alias host[15:12] = nib_hi;
//^^^^^ keyword.control.alias.sv
//      ^^^^ variable.other.sv
//          ^ punctuation.section.brackets.begin.sv
//           ^^ constant.numeric.integer.sv
//             ^ punctuation.separator.colon.sv
//              ^^ constant.numeric.integer.sv
//                ^ punctuation.section.brackets.end.sv
//                  ^ keyword.operator.assignment.sv
//                    ^^^^^^ variable.other.sv
//                          ^ punctuation.terminator.semicolon.sv
  alias host[3:0] = nib_lo;
//^^^^^ keyword.control.alias.sv
//      ^^^^ variable.other.sv
//          ^ punctuation.section.brackets.begin.sv
//              ^ punctuation.section.brackets.end.sv
//                ^ keyword.operator.assignment.sv
//                  ^^^^^^ variable.other.sv

  // A concatenation as one side: the bits of lane, rotated right by one
  alias {rotated[6:0], rotated[7]} = lane;
//^^^^^ keyword.control.alias.sv
//      ^ punctuation.section.braces.begin.sv
//       ^^^^^^^ variable.other.sv
//              ^ punctuation.section.brackets.begin.sv
//               ^ constant.numeric.integer.sv
//                ^ punctuation.separator.colon.sv
//                 ^ constant.numeric.integer.sv
//                  ^ punctuation.section.brackets.end.sv
//                   ^ punctuation.separator.comma.sv
//                     ^^^^^^^ variable.other.sv
//                               ^ punctuation.section.braces.end.sv
//                                 ^ keyword.operator.assignment.sv
//                                   ^^^^ variable.other.sv
//                                       ^ punctuation.terminator.semicolon.sv

  // Statements that share a net add up, so tap_x, tap_y and tap_z are one net
  alias tap_x = tap_y;
//^^^^^ keyword.control.alias.sv
//      ^^^^^ variable.other.sv
//            ^ keyword.operator.assignment.sv
//              ^^^^^ variable.other.sv
//                   ^ punctuation.terminator.semicolon.sv
  alias tap_z = tap_y;
//^^^^^ keyword.control.alias.sv
//      ^^^^^ variable.other.sv
//            ^ keyword.operator.assignment.sv
//              ^^^^^ variable.other.sv
//                   ^ punctuation.terminator.semicolon.sv

  alias nib_lo = probe;
//^^^^^ keyword.control.alias.sv
//      ^^^^^^ variable.other.sv
//             ^ keyword.operator.assignment.sv
//               ^^^^^ variable.other.sv
//                    ^ punctuation.terminator.semicolon.sv

endmodule
