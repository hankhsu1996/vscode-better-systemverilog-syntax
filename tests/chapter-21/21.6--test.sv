// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

initial begin
  if ($test$plusargs("TEST")) $display("TEST argument found");
//    ^^^^^^^^^^^^^^ entity.name.function.sv
//                   ^^^^^^ string.quoted.double.sv
  else $display("TEST argument not found");
end

endmodule
