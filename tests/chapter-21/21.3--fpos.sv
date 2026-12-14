// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

initial begin
  int fd;
  fd = $fopen("tmp.txt", "w");
  $display(":assert: (%d == 0)", $ftell(fd));
//                               ^^^^^^ entity.name.function.sv
//                                      ^^ variable.other.sv
  $fseek(fd, 12, 0);
//^^^^^^ entity.name.function.sv
//       ^^ variable.other.sv
//           ^^ constant.numeric.integer.sv
//               ^ constant.numeric.integer.sv
  $display(":assert: (%d == 12)", $ftell(fd));
  $rewind(fd);
//^^^^^^^ entity.name.function.sv
  $display(":assert: (%d == 0)", $ftell(fd));
  $fclose(fd);
end

endmodule
