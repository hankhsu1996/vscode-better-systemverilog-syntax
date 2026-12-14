// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

logic signed [7:0] a;

initial begin
  a = $signed(4'b1000);
//    ^^^^^^^^^^^^^^^^ meta.system-tf-call.sv
//    ^^^^^^^ entity.name.function.sv
  $display(":assert: (-8 == %d)", a);
end

endmodule
