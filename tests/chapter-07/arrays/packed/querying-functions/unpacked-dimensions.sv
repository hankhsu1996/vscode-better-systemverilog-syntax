// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top ();

bit [7:0] arr;

initial begin
  $display(":assert: (%d == 0)", $unpacked_dimensions(arr));
//                               ^^^^^^^^^^^^^^^^^^^^ entity.name.function.sv
end

endmodule
