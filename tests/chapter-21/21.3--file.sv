// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

initial begin
  int fd;
  fd = $fopen("tmp.txt", "w");
//     ^^^^^^ entity.name.function.sv
//            ^^^^^^^^^ string.quoted.double.sv
//                       ^^^ string.quoted.double.sv
  $fclose(fd);
//^^^^^^^ entity.name.function.sv
//        ^^ variable.other.sv
end

endmodule
