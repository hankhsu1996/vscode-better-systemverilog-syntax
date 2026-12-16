// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

`define XXX 1
//<------- keyword.control.define.sv
//      ^^^ entity.name.function.preprocessor.sv
//          ^ constant.numeric.integer.sv

`ifdef XXX
//<------ keyword.control.ifdef.sv
//     ^^^ entity.name.function.preprocessor.sv
`undef XXX
//<------ keyword.control.undef.sv
//     ^^^ entity.name.function.preprocessor.sv
`elsif YYY
//<------ keyword.control.elsif.sv
//     ^^^ entity.name.function.preprocessor.sv
`define XXX 0
//<------- keyword.control.define.sv
//      ^^^ entity.name.function.preprocessor.sv
//          ^ constant.numeric.integer.sv
`endif
//<----- keyword.control.endif.sv

`ifndef YYY
//<------- keyword.control.ifndef.sv
//      ^^^ entity.name.function.preprocessor.sv
`define YYY 0
//<------- keyword.control.define.sv
//      ^^^ entity.name.function.preprocessor.sv
//          ^ constant.numeric.integer.sv
`else
//<---- keyword.control.else.sv
`define XXX 0
//<------- keyword.control.define.sv
//      ^^^ entity.name.function.preprocessor.sv
//          ^ constant.numeric.integer.sv
`endif
//<----- keyword.control.endif.sv

`undefineall
//<------------ keyword.control.undefineall.sv

module d();
endmodule
