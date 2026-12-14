// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

int a;
int b;

initial begin
  b = (++a);
//    ^^^^^ meta.parenthesis.sv
//    ^ punctuation.section.group.begin.sv
//     ^^ keyword.operator.incdec.sv
//       ^ variable.other.sv
//        ^ punctuation.section.group.end.sv
end

endmodule
