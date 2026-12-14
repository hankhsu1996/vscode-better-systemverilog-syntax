// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

int a;

initial begin
  $monitoron;
//^^^^^^^^^^ entity.name.function.sv
  $monitor(a);
//^^^^^^^^ entity.name.function.sv
//         ^ variable.other.sv
  $monitorb(a);
//^^^^^^^^^ entity.name.function.sv
//          ^ variable.other.sv
  $monitoro(a);
//^^^^^^^^^ entity.name.function.sv
//          ^ variable.other.sv
  $monitorh(a);
//^^^^^^^^^ entity.name.function.sv
//          ^ variable.other.sv
  $monitoroff;
//^^^^^^^^^^^ entity.name.function.sv
end

endmodule
