// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// Intentionally invalid. The directive `unconnected_drive takes one of two arguments - pull1 or
// pull0.
`unconnected_drive
//<------------------ keyword.control.unconnected-drive.sv
`nounconnected_drive
