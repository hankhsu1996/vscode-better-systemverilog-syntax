// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

localparam a = fun(3);
//             ^^^ entity.name.function.sv
function int fun(int val);
  return val + 1;
endfunction

initial
  $display(":assert: (%d == 4)", a);

endmodule
