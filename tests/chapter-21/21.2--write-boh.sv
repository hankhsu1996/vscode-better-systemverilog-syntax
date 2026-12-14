// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

initial begin
  int val = 1234;
  $writeb(val);
//^^^^^^^ entity.name.function.sv
//        ^^^ variable.other.sv
  $writeo(val);
//^^^^^^^ entity.name.function.sv
//        ^^^ variable.other.sv
  $writeh(val);
//^^^^^^^ entity.name.function.sv
//        ^^^ variable.other.sv
end

endmodule
