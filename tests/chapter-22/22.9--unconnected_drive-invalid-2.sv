// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// Intentionally invalid. The directive `unconnected_drive takes one of two arguments - pull1 or
// pull0.
`unconnected_drive pull2
//<------------------ keyword.control.unconnected-drive.sv
//                 ^^^^^ variable.other.sv
`nounconnected_drive
