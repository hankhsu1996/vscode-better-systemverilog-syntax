// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module ts();
`pragma protect
//<------- keyword.control.pragma.sv
//      ^^^^^^^ entity.other.attribute-name.sv
  wire protected_wire;
`pragma protect end
//<------- keyword.control.pragma.sv
//      ^^^^^^^ entity.other.attribute-name.sv
//              ^^^ variable.other.sv
endmodule
