// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

int fd;
int c;

initial begin
  fd = $fopen("tmp.txt", "w");
  $fscanf(fd, "%d", c);
//^^^^^^^ entity.name.function.sv
//        ^^ variable.other.sv
//            ^^^^ string.quoted.double.sv
//                  ^ variable.other.sv
end

final
  $fclose(fd);

endmodule
