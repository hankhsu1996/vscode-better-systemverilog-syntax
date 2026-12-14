// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

initial begin
  int fd;
  fd = $fopen("tmp.txt", "w");
  $fflush();
//^^^^^^^ entity.name.function.sv
  $fclose(fd);
end

endmodule
