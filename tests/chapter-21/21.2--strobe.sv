// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

logic clk;
int a;

always @(posedge clk) begin
  $strobe(a);
//^^^^^^^ entity.name.function.sv
//        ^ variable.other.sv
  $strobeb(a);
//^^^^^^^^ entity.name.function.sv
//         ^ variable.other.sv
  $strobeo(a);
//^^^^^^^^ entity.name.function.sv
//         ^ variable.other.sv
  $strobeh(a);
//^^^^^^^^ entity.name.function.sv
//         ^ variable.other.sv
end

endmodule
