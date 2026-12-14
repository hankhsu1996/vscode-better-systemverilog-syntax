// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();
  string a = "Test";
  string b = "TEST";
  int c = a.icompare(b);
//          ^^^^^^^^ entity.name.function.sv
endmodule
