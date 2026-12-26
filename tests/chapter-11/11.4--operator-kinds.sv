// SYNTAX TEST "source-text.sv"

// An operator's scope names its kind (11.4.3 to 11.4.10), taken from the token
// alone. Plus and minus are arithmetic, and the bit operators bitwise, whether
// unary or binary, so nothing before an operator, on its line or an earlier
// one, changes its scope.

  module m;
    initial begin
      x = a + b - c * d / e % f ** g;
//          ^   ^   ^   ^   ^   ^^ keyword.operator.arithmetic.sv
      x = a == b != c === d !== e ==? f !=? g;
//          ^^   ^^   ^^^   ^^^   ^^^   ^^^ keyword.operator.comparison.sv
      x = a < b <= c > d >= e;
//          ^   ^^   ^   ^^ keyword.operator.relational.sv
      x = !a && b || c -> d <-> e;
//        ^  ^^   ^^   ^^   ^^^ keyword.operator.logical.sv
      x = ~a & b | c ^ d ~^ e ^~ f;
//        ^  ^   ^   ^   ^^   ^^ keyword.operator.bitwise.sv
      x = &a | ~&b | |c | ~|d | ^e | ~^f | ^~g;
//        ^  ^ ^^  ^ ^  ^ ^^  ^ ^  ^ ^^  ^ ^^ keyword.operator.bitwise.sv
      x = a << 1 >> 2 <<< 3 >>> 4;
//          ^^   ^^   ^^^   ^^^ keyword.operator.bitwise.shift.sv

      // Where an operand is expected, on the same line or after a break
      x = (
        -a);
//      ^ keyword.operator.arithmetic.sv
      x = (/* c */ -a);
//                 ^ keyword.operator.arithmetic.sv
      x = {-a, &b};
//         ^ keyword.operator.arithmetic.sv
//             ^ keyword.operator.bitwise.sv
      x = c ? -a : &b;
//            ^ keyword.operator.arithmetic.sv
//                 ^ keyword.operator.bitwise.sv
      x = a * -b - -c;
//          ^ ^  ^ ^ keyword.operator.arithmetic.sv
      x = a & &b;
//          ^ ^ keyword.operator.bitwise.sv
      x = !-a;
//        ^ keyword.operator.logical.sv
//         ^ keyword.operator.arithmetic.sv
      x = y[-1];
//          ^ keyword.operator.arithmetic.sv
      return -a;
//           ^ keyword.operator.arithmetic.sv

      // After an operand, on the same line or after a break
      x = a
        - b;
//      ^ keyword.operator.arithmetic.sv
x = a
- b;
//<- keyword.operator.arithmetic.sv
      x = a /* c */ & b;
//                  ^ keyword.operator.bitwise.sv

      // A <= in a statement assigns, and in an expression compares. A name
      // alone on its line would start an instance.
      x[0]
        <= a;
//      ^^ keyword.operator.assignment.sv
      if (a
        <= b) x = 1;
//      ^^ keyword.operator.relational.sv
    end
  endmodule

  module n;
    covergroup cg @(posedge c);
      p: coverpoint a;
      q: coverpoint b;
      r: cross p, q {
        bins s = !binsof(p) && binsof(q) || binsof(p);
//               ^          ^^           ^^ keyword.operator.logical.sv
      }
    endgroup
    specify
      $setup(d, posedge c &&& ~e, 1);
//                            ^ keyword.operator.bitwise.sv
      $setup(d, posedge c &&& e === 1'b1, 1);
//                              ^^^ keyword.operator.comparison.sv
    endspecify
  endmodule

  // A star alone in a group or brackets is not an operator, and one after an
  // operand there is
  module o;
    int aa[*];
//         ^ keyword.operator.wildcard.sv
    initial begin
      x = y[a * b];
//            ^ keyword.operator.arithmetic.sv
      @( * ) x = 1;
//       ^ keyword.operator.wildcard.sv
      @(a * b) x = 1;
//        ^ keyword.operator.arithmetic.sv
    end
    sequence s;
      a ##[*] b ##[+] c ##[1 + 1:2 * 2] d;
//         ^ keyword.operator.cycle-delay.sv
//                 ^ keyword.operator.cycle-delay.sv
//                           ^     ^ keyword.operator.arithmetic.sv
    endsequence
  endmodule

  // An operator is never the first character of a longer token
  module p;
    property q;
      if (c) (##1 a |-> b);
//                  ^^^ keyword.operator.property.sv
    endproperty
    assign x = a|-b;
//              ^ keyword.operator.bitwise.sv
//               ^ keyword.operator.arithmetic.sv
  endmodule
