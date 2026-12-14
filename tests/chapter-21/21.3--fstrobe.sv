// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

logic clk;
logic a;

int fd;

always @(posedge clk) begin
  $fstrobe(fd, a);
//^^^^^^^^ entity.name.function.sv
//         ^^ variable.other.sv
//             ^ variable.other.sv
  $fstrobe(fd, a);
  $fstrobe(fd, a);
  $fstrobe(fd, a);
end

initial begin
  fd = $fopen("tmp.txt", "w");
end

final
  $fclose(fd);

endmodule
