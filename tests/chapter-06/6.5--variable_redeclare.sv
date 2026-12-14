// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// Intentionally invalid. Variable redeclaration.
module top();
  reg v;
//^^^ entity.name.type.sv
  wire v;
//^^^^ entity.name.type.sv
endmodule
