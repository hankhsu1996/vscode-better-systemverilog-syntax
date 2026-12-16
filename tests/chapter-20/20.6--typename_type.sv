// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

initial begin
  $display(":assert: ('%s' == 'logic')", $typename(logic));
//                                       ^^^^^^^^^ entity.name.function.sv
//                                                 ^^^^^ storage.type.built-in.sv
end

endmodule
