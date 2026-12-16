// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// Intentionally invalid. Variable redeclaration.
module top();
  reg v;
//^^^ storage.type.built-in.sv
  wire v;
//^^^^ storage.type.built-in.sv
endmodule
