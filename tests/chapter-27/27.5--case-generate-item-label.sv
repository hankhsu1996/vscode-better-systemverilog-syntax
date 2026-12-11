// SYNTAX TEST "source-text.sv"

// An item of a case generate holds a generate block after its label (27.5),
// and the label of the next item follows it. That holds after an item that ends
// at a semicolon, such as an instance with parameters, a type declaration or an
// import, and after one that ends at its own closer, such as a function. A
// "default" after the colon of a label starts a default clocking or default
// disable item.

module m;
  case (W)
    0: sub #(.N(1)) u0 (.a(d));
    W <= 4: typedef logic [3:0] t;
//    ^^ keyword.operator.relational.sv
    W <= 8: default disable iff (r);
//    ^^ keyword.operator.relational.sv
//          ^^^^^^^ keyword.other.default.sv
    9: import p::*;
    W <= 10: default clocking cb @(posedge c); endclocking
    W <= 11: function void f; endfunction
//    ^^ keyword.operator.relational.sv
    W <= 12: covergroup g; endgroup
//    ^^ keyword.operator.relational.sv
    W <= 13: sub u0 (.a(d));
//    ^^ keyword.operator.relational.sv
    A, B: sub u1 (.a(d));
//  ^ variable.other.constant.sv
//   ^ punctuation.separator.comma.sv
//     ^ variable.other.constant.sv
//      ^ punctuation.separator.colon.sv
//            ^^ variable.other.sv
    default: sub u2 (.a(d));
//  ^^^^^^^ keyword.control.default.sv
//         ^ punctuation.separator.colon.sv
  endcase
endmodule
