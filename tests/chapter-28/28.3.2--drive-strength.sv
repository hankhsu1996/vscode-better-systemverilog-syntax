// SYNTAX TEST "source-text.sv"

module gate_strengths;
  nand (highz1, weak0) g1 (y, a, b);
//      ^^^^^^ storage.modifier.highz1.sv
//              ^^^^^ storage.modifier.weak0.sv
  pullup (pull1) p1 (y);
//        ^^^^^ storage.modifier.pull1.sv
endmodule
