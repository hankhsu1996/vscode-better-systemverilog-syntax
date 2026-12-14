// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

initial begin
  logic val;
  $display(":assert: ('%s' == 'logic')", $typename(val));
//                                       ^^^^^^^^^ entity.name.function.sv
//                                                 ^^^ variable.other.sv
end

endmodule
