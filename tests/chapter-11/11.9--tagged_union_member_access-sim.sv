// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

typedef union tagged {
  void Invalid;
  int Valid;
} u_int;

u_int a;

int b;

initial begin
  a = tagged Valid(42);
//    ^^^^^^ keyword.other.tagged.sv
//           ^^^^^ variable.other.enummember.sv
//                ^^^ meta.parenthesis.sv
  b = a.Valid;
  $display(":assert: (42 == %d)", b);
end

endmodule
