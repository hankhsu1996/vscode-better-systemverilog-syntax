// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module empty (
);
  /* multi
//^^ punctuation.definition.comment.sv
//   ^^^^^^ comment.block.sv
     line
//   ^^^^ comment.block.sv
     comment
//   ^^^^^^^ comment.block.sv
   */
// ^^ punctuation.definition.comment.sv

  // single line comment
//^^ punctuation.definition.comment.sv
//   ^^^^^^^^^^^^^^^^^^^ comment.line.sv
endmodule
