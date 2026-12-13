// SYNTAX TEST "source-text.sv"

module multidimensional_subarrays();

shortint frames[3][2][5], backup[3][2][5];
//             ^^^ meta.dimension.sv
//                ^^^ meta.dimension.sv
//                   ^^^ meta.dimension.sv
//                      ^ punctuation.separator.comma.sv
//                              ^^^ meta.dimension.sv
//                                 ^^^ meta.dimension.sv
//                                    ^^^ meta.dimension.sv

initial begin
  frames[2][1][0] = 3;
//      ^^^ meta.dimension.sv
//         ^^^ meta.dimension.sv
//            ^^^ meta.dimension.sv
  frames[2][0][4] = 9;
  backup[0] = frames[2];
//      ^^^ meta.dimension.sv
//                  ^^^ meta.dimension.sv
  $display("%0d %0d", backup[0][1][0], backup[0][0][4]);
end

endmodule
