// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

logic [31:0] mem1 [1023:0];
string fname1 = "test1.mem";

initial begin
  $readmemh(fname1, mem1);
//^^^^^^^^^ entity.name.function.sv
//          ^^^^^^ variable.other.sv
//                  ^^^^ variable.other.sv
end

endmodule
