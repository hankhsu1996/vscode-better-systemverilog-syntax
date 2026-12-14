// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

initial begin
  $fatal(2, "fatal");
//^^^^^^ entity.name.function.sv
//       ^ constant.numeric.integer.sv
//          ^^^^^^^ string.quoted.double.sv
end

endmodule
