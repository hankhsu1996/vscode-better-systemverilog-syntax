// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

logic a = 1;
logic b = 1;
logic c = 0;
logic d;

function int fun(logic a);
  $display(":assert: (False)");
  return a;
endfunction

initial begin
  d = a && (b || fun(c));
//    ^ variable.other.sv
//      ^^ keyword.operator.logical.sv
//         ^ punctuation.section.group.begin.sv
//          ^ variable.other.sv
//            ^^ keyword.operator.logical.sv
//               ^^^ entity.name.function.sv
//                     ^ punctuation.section.group.end.sv
  $display(":assert: (1 == %d)", d);
end

endmodule
