// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

`unconnected_drive pull1
//<------------------ keyword.control.unconnected-drive.sv
//                 ^^^^^ storage.modifier.pull1.sv

module ts();
endmodule

`nounconnected_drive
//<-------------------- keyword.control.nounconnected-drive.sv
