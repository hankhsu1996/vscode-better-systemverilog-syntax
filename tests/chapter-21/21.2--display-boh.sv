// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

initial begin
  int val = 1234;
  $displayb(val);
//^^^^^^^^^ entity.name.function.sv
//          ^^^ variable.other.sv
  $displayo(val);
//^^^^^^^^^ entity.name.function.sv
//          ^^^ variable.other.sv
  $displayh(val);
//^^^^^^^^^ entity.name.function.sv
//          ^^^ variable.other.sv
end

endmodule
