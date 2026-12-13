// SYNTAX TEST "source-text.sv"

module parameter_aggregate();
  parameter logic [15:0] LIMITS [1:3] = '{100, 250, 999};
//^^^^^^^^^ storage.modifier.parameter.sv
//          ^^^^^ entity.name.type.sv
//                ^^^^^^ meta.dimension.sv
//                       ^^^^^^ variable.other.constant.sv
//                              ^^^^^ meta.dimension.sv
//                                    ^ keyword.operator.assignment.sv
//                                      ^^^^^^^^^^^^^^^^ meta.pattern.sv
//                                        ^^^ constant.numeric.integer.sv
endmodule
