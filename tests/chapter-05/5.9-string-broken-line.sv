// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

  initial begin
    $display("broken \
//           ^^^^^^^^^ string.quoted.double.sv
//           ^ punctuation.definition.string.begin.sv
              line");
//            ^^^^^ string.quoted.double.sv
//                ^ punctuation.definition.string.end.sv
  end

endmodule
