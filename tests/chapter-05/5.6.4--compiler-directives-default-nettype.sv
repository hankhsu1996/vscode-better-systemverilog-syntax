// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

`default_nettype wire
//<---------------- keyword.control.default-nettype.sv
//               ^^^^ storage.type.built-in.sv
`default_nettype none
//<---------------- keyword.control.default-nettype.sv
//               ^^^^ storage.type.built-in.sv
module dn();
endmodule
