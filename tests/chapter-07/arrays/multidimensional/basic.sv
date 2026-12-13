// SYNTAX TEST "source-text.sv"

module multidimensional_basic();

// A memory: one packed and one unpacked dimension.
logic [11:0] rom [0:1023];
//    ^^^^^^ meta.dimension.sv
//               ^^^^^^^^ meta.dimension.sv

// Six entries, each a pair of 16-bit halves.
logic [1:0] [15:0] pairs [0:5];
//    ^^^^^ meta.dimension.sv
//          ^^^^^^ meta.dimension.sv
//                       ^^^^^ meta.dimension.sv

// Two of each kind. Packed dimensions vary faster than unpacked ones.
logic [0:2] [3:0] cube [4:1] [0:6];
//    ^^^^^ meta.dimension.sv
//          ^^^^^ meta.dimension.sv
//                     ^^^^^ meta.dimension.sv
//                           ^^^^^ meta.dimension.sv

endmodule
