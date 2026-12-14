// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

  task mytask;
//^^^^ storage.type.task.sv
//     ^^^^^^ entity.name.function.sv
    $display(":assert: True");
  endtask
//^^^^^^^ storage.type.task.sv

// The code snippet demonstrates a limitation in the syntax highlighting extension.
// In this case, the task "myTask" is not recognized as a function because it is not preceded by a "(".
// As a result, the syntax highlighting may not accurately represent the code structure.
// Semantic highlighting, which provides more accurate highlighting based on code semantics, is not available in this extension.

initial
  mytask;
//^^^^^^ variable.other.sv
endmodule
