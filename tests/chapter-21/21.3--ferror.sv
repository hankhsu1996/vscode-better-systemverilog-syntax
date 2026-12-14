// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

initial begin
  int fd;
  string str;
  integer errno;
  fd = $fopen("tmp.txt", "w");
  errno = $ferror(fd, str);
//        ^^^^^^^ entity.name.function.sv
//                ^^ variable.other.sv
//                    ^^^ variable.other.sv
  $display(errno);
  $display(str);
  $fclose(fd);
end

endmodule
