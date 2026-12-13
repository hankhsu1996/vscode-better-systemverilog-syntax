// SYNTAX TEST "source-text.sv"

// The target is wider than the 40-bit stream, so the stream is padded.

module instr_pack;

byte opcode = 8'h2c;
shortint addr = 16'h01f0;
shortint imm = -5;

initial begin
  bit [63:0] slot = {<< 8 {opcode, addr, imm}};
//                  ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.concatenation.sv
//                   ^^ keyword.operator.stream.sv
//                      ^ constant.numeric.integer.sv
//                        ^^^^^^^^^^^^^^^^^^^ meta.concatenation.sv meta.concatenation.sv
  $display("padded slot %h", slot);
end

endmodule
