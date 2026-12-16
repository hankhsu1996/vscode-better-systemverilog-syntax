// SYNTAX TEST "source-text.sv"

module sel_buf (z, d, en);
  input en, d;
  output z;
  `ifdef GATE_LEVEL
//^^^^^^ keyword.control.ifdef.sv
//       ^^^^^^^^^^ entity.name.function.preprocessor.sv
    bufif1 u_drv (z, d, en);
//  ^^^^^^ storage.type.built-in.sv
  `else
//^^^^^ keyword.control.else.sv
    wire z = en ? d : 1'bz;
//  ^^^^ storage.type.built-in.sv
  `endif
//^^^^^^ keyword.control.endif.sv
endmodule
