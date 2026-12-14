// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top ();

bit [7:0] arr[];

initial begin
  arr = new [ 16 ];
  $display(":assert: (%d == 16)", arr.size);
//                                    ^^^^ entity.name.function.sv
  arr = new [ 8 ];
  $display(":assert: (%d == 8)", arr.size);
end

endmodule
