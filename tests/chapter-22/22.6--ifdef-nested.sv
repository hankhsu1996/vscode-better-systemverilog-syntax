// SYNTAX TEST "source-text.sv"

module core_cfg;
`define WITH_FPU
//<------ keyword.control.define.sv
`define FPU_DOUBLE
//<------ keyword.control.define.sv
`define CACHE_WRITEBACK
//<------ keyword.control.define.sv
`define BOOT_ROM
//<------ keyword.control.define.sv
`ifdef WITH_CACHE
//<---- keyword.control.ifdef.sv
  `ifdef CACHE_WRITEBACK
//^^^^^^ keyword.control.ifdef.sv
    localparam bit WriteBack = 1;
  `else
//^^^^^ keyword.control.else.sv
    localparam bit WriteBack = 0;
  `endif
//^^^^^^ keyword.control.endif.sv
`else
//<----- keyword.control.else.sv
  `ifdef WITH_FPU
//^^^^^^ keyword.control.ifdef.sv
    `ifdef FPU_DOUBLE
//  ^^^^^^ keyword.control.ifdef.sv
      localparam int FpWidth = 64;
    `else
//  ^^^^^ keyword.control.else.sv
      localparam int FpWidth = 32;
    `endif
//  ^^^^^^ keyword.control.endif.sv
  `else
//^^^^^ keyword.control.else.sv
    localparam int FpWidth = 0;
  `endif
//^^^^^^ keyword.control.endif.sv
`endif
//<------ keyword.control.endif.sv
`ifdef BOOT_ROM
//<---- keyword.control.ifdef.sv
  logic [31:0] rom [256];
`endif
//<------ keyword.control.endif.sv
endmodule
