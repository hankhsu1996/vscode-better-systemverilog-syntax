// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

`include "include_directory/defs.sv"
//<-------- keyword.control.include.sv
//       ^^^^^^^^^^^^^^^^^^^^^^^^^^^ string.quoted.double.sv
module top ();
initial begin
        $display(":assert:(`TWO_PLUS_TWO == 5)");
//                         ^^^^^^^^^^^^^ string.quoted.double.sv
  $display(":assert:('%s' == '%s')", `define_var, "define_var");
//                                   ^^^^^^^^^^^ entity.name.function.preprocessor.sv
end

endmodule
