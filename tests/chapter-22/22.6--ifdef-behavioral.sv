// SYNTAX TEST "source-text.sv"

module sel_buf (z, d, en);
  input en, d;
  output z;
  `ifdef GATE_LEVEL
//^^^^^^ keyword.control.ifdef.sv
//       ^^^^^^^^^^ meta.preprocessor.macro-name.sv
    bufif1 u_drv (z, d, en);
//  ^^^^^^ entity.name.type.sv
  `else
//^^^^^ keyword.control.else.sv
    wire z = en ? d : 1'bz;
//  ^^^^ entity.name.type.sv
  `endif
//^^^^^^ keyword.control.endif.sv
endmodule
