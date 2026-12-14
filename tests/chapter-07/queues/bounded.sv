// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top ();

int q[$:2]; // 3 elements
//    ^ constant.numeric.dollar.sv
//     ^ punctuation.separator.colon.sv
//      ^ constant.numeric.integer.sv

initial begin
  q.push_back(1);
//  ^^^^^^^^^ entity.name.function.sv
  q.push_back(2);
  q.push_back(3);
  $display(":assert: ((%d == 1) and (%d == 2) and (%d == 3))",
    q[0], q[1], q[2]);

  $display(":re: BEGIN:QUEUE_FULL"); // expect warning
  q.push_back(4);
  $display(":re: END");
  $display(":assert: (%d==3)", q.size);
end

endmodule
