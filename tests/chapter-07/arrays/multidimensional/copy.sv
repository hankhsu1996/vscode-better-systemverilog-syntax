// SYNTAX TEST "source-text.sv"

// One element of a multidimensional array copied to another.
module multidimensional_copy();

logic [1:0] [15:0] src_words [0:7];
//    ^^^^^ meta.dimension.sv
//          ^^^^^^ meta.dimension.sv
//                           ^^^^^ meta.dimension.sv
logic [1:0] [15:0] dst_words [0:7];

initial begin
  src_words[3] = 32'h1234_5678;
  dst_words[6] = src_words[3];
  $display("%h", dst_words[6]);
end

endmodule
