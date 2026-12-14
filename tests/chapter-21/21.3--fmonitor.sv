// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

logic a;

int fd;
string str = "abc";

initial begin
  fd = $fopen("tmp.txt", "w");
  $fmonitor(fd, a);
//^^^^^^^^^ entity.name.function.sv
//          ^^ variable.other.sv
//              ^ variable.other.sv
  $fmonitorb(fd, a);
//^^^^^^^^^^ entity.name.function.sv
//           ^^ variable.other.sv
//               ^ variable.other.sv
  $fmonitoro(fd, a);
//^^^^^^^^^^ entity.name.function.sv
//           ^^ variable.other.sv
//               ^ variable.other.sv
  $fmonitorh(fd, a);
//^^^^^^^^^^ entity.name.function.sv
//           ^^ variable.other.sv
//               ^ variable.other.sv
end

final
  $fclose(fd);

endmodule
