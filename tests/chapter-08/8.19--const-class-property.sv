// SYNTAX TEST "source-text.sv"

// A constant class property takes a constant expression as its value
// (8.19, A.1.9). A comma makes it a data declaration, whose later names take
// an ordinary expression (A.2.4).

class c;
  const int k = 5;
//              ^ meta.constant-expression.sv constant.numeric.integer.sv
  static const int m = k + 1;
//^^^^^^ storage.modifier.static.sv
//                     ^ meta.constant-expression.sv
  local const int a = 1, b = a;
//^^^^^ storage.modifier.local.sv
//                    ^ meta.constant-expression.sv
//                     ^ punctuation.separator.comma.sv
//                       ^ variable.other.sv
//                           ^ variable.other.sv - meta.constant-expression.sv
//                            ^ punctuation.terminator.semicolon.sv
endclass
