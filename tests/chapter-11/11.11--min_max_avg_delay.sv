// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

initial begin
  #(100:200:300) $display("Done");
//^ punctuation.definition.delay.sv
// ^ punctuation.section.group.begin.sv
//  ^^^ constant.numeric.integer.sv
//     ^ punctuation.separator.colon.sv
//      ^^^ constant.numeric.integer.sv
//         ^ punctuation.separator.colon.sv
//          ^^^ constant.numeric.integer.sv
//             ^ punctuation.section.group.end.sv
end

endmodule
