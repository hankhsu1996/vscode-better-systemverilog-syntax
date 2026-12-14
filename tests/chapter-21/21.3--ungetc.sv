// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

int fd;

initial begin
  fd = $fopen("tmp.txt", "w");
  $ungetc(123, fd);
//^^^^^^^ entity.name.function.sv
//        ^^^ constant.numeric.integer.sv
//             ^^ variable.other.sv
  $display(":assert: (%d == %d)", 123, $fgetc(fd));
end

final
  $fclose(fd);

endmodule
