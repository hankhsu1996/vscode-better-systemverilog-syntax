// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// Intentionally invalid. It shall be illegal for the `resetall directive to be specified within a
// design element.
`resetall
//<--------- keyword.control.resetall.sv
module top ();
`resetall
//<--------- keyword.control.resetall.sv
endmodule
