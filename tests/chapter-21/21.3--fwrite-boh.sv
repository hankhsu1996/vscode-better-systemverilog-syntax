// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

int fd;
string str = "abc";

initial begin
  fd = $fopen("tmp.txt", "w");
  $fwriteb(fd, str);
//^^^^^^^^ entity.name.function.sv
//         ^^ variable.other.sv
//             ^^^ variable.other.sv
  $fwriteo(fd, str);
//^^^^^^^^ entity.name.function.sv
//         ^^ variable.other.sv
//             ^^^ variable.other.sv
  $fwriteh(fd, str);
//^^^^^^^^ entity.name.function.sv
//         ^^ variable.other.sv
//             ^^^ variable.other.sv
end

final
  $fclose(fd);

endmodule
