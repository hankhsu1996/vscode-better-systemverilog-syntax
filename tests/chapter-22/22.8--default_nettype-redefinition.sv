// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

`default_nettype wire
//<---------------- keyword.control.default-nettype.sv
//               ^^^^ storage.type.built-in.sv
`default_nettype tri
//<---------------- keyword.control.default-nettype.sv
//               ^^^ storage.type.built-in.sv
`default_nettype tri0
//<---------------- keyword.control.default-nettype.sv
//               ^^^^ storage.type.built-in.sv
`default_nettype tri1
//<---------------- keyword.control.default-nettype.sv
//               ^^^^ storage.type.built-in.sv
`default_nettype wand
//<---------------- keyword.control.default-nettype.sv
//               ^^^^ storage.type.built-in.sv
`default_nettype triand
//<---------------- keyword.control.default-nettype.sv
//               ^^^^^^ storage.type.built-in.sv
`default_nettype wor
//<---------------- keyword.control.default-nettype.sv
//               ^^^ storage.type.built-in.sv
`default_nettype trior
//<---------------- keyword.control.default-nettype.sv
//               ^^^^^ storage.type.built-in.sv
`default_nettype trireg
//<---------------- keyword.control.default-nettype.sv
//               ^^^^^^ storage.type.built-in.sv
`default_nettype uwire
//<---------------- keyword.control.default-nettype.sv
//               ^^^^^ storage.type.built-in.sv
`default_nettype none
//<---------------- keyword.control.default-nettype.sv
//               ^^^^ storage.type.built-in.sv
