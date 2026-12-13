// SYNTAX TEST "source-text.sv"

module ram_style;
`ifndef TARGET_ASIC
//<------- keyword.control.ifndef.sv
  `ifdef FPGA_XILINX
//^^^^^^ keyword.control.ifdef.sv
    localparam int Style = 1;
  `elsif FPGA_LATTICE
//^^^^^^ keyword.control.elsif.sv
    localparam int Style = 2;
  `else
//^^^^^ keyword.control.else.sv
    localparam int Style = 0;
  `endif
//^^^^^^ keyword.control.endif.sv
`elsif LOW_POWER
//<------ keyword.control.elsif.sv
  `ifndef RETENTION
//^^^^^^^ keyword.control.ifndef.sv
    localparam int Style = 3;
  `else
//^^^^^ keyword.control.else.sv
    localparam int Style = 4;
    initial $info("retention cells in use");
  `endif
//^^^^^^ keyword.control.endif.sv
`else
//<--- keyword.control.else.sv
  localparam int Style = 5;
`endif
//<------ keyword.control.endif.sv
endmodule
