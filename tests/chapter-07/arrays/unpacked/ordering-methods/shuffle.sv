// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top ();

int ia[] = { 1, 2, 3, 4, 5 };

initial begin
  $display(":info: { %d, %d, %d, %d, %d }",
    ia[0], ia[1], ia[2], ia[3], ia[4]);
  ia.shuffle;
//   ^^^^^^^ entity.name.function.sv
  $display(":info: { %d, %d, %d, %d, %d }",
    ia[0], ia[1], ia[2], ia[3], ia[4]);
end

endmodule
