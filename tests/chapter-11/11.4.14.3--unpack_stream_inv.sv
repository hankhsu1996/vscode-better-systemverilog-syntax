// SYNTAX TEST "source-text.sv"

// The 40-bit stream does not fit in a 16-bit target, which is an error.

module instr_pack;

byte opcode = 8'h2c;
shortint addr = 16'h01f0;
shortint imm = -5;

initial begin
  shortint narrow = {<<{opcode, addr, imm}};
//                  ^^^^^^^^^^^^^^^^^^^^^^^ meta.concatenation.sv
//                   ^^ keyword.operator.stream.sv
//                     ^^^^^^^^^^^^^^^^^^^ meta.concatenation.sv meta.concatenation.sv
end

endmodule
