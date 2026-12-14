// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

string str = "1234";
int c;

initial begin
  $sscanf(str, "%d", c);
//^^^^^^^ entity.name.function.sv
//        ^^^ variable.other.sv
//             ^^^^ string.quoted.double.sv
//                   ^ variable.other.sv
  $display(":assert: (%d == %s)", c, str);
end

endmodule
