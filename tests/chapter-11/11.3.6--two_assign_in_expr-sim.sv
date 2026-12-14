// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

int a;
int b;
int c;
int d;
int e;

initial begin
        c = a;
        e = b;
        d = ((b += (a+=1) + 1));
//          ^^^^^^^^^^^^^^^^^^^ meta.parenthesis.sv
//           ^^^^^^^^^^^^^^^^^ meta.parenthesis.sv meta.parenthesis.sv
//            ^ variable.other.sv
//              ^^ keyword.operator.assignment.sv
//                 ^^^^^^ meta.parenthesis.sv
//                  ^ variable.other.sv
//                   ^^ keyword.operator.assignment.sv
//                     ^ constant.numeric.integer.sv
//                        ^ keyword.operator.arithmetic.sv
//                          ^ constant.numeric.integer.sv
        $display(":assert: (%d == %d)", b, (e+c+2));
        $display(":assert: (%d == %d)", d, (e+c+2));
end

endmodule
