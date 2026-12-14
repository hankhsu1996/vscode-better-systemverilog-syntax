// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

  task automatic mytask;
//^^^^ storage.type.task.sv
//     ^^^^^^^^^ storage.modifier.automatic.sv
//               ^^^^^^ entity.name.function.sv
    int a = 0;
    a++;
    $display(":assert:(%d == 1)", a);
  endtask

initial begin
  mytask;
  mytask;
  mytask;
  mytask;
end

endmodule
