// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

logic [31:0] mem0 [1023:0];
string fname0 = "test0.mem";

initial begin
  $readmemb(fname0, mem0);
//^^^^^^^^^ entity.name.function.sv
//          ^^^^^^ variable.other.sv
//                  ^^^^ variable.other.sv
end

endmodule
