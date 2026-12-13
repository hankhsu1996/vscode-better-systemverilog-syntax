// SYNTAX TEST "source-text.sv"

module instr_pack;

byte opcode = 8'h2c;
shortint addr = 16'h01f0;
shortint imm = -5;

initial begin
  bit [39:0] instr = {<< 8 {opcode, addr, imm}};
//                   ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.concatenation.sv
//                    ^^ keyword.operator.stream.sv
//                       ^ constant.numeric.integer.sv
//                         ^^^^^^^^^^^^^^^^^^^ meta.concatenation.sv meta.concatenation.sv
  $display("opcode %h addr %h imm %h packed as %h", opcode, addr, imm, instr);
end

endmodule
