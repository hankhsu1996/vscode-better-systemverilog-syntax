// SYNTAX TEST "source-text.sv"

// The condition of an if may match a pattern, which binds a name after a dot
// or matches anything with .*, and may add a condition after &&& (12.6.2,
// A.6.6).

module m;
  initial begin
    if (v matches tagged Valid .n &&& n > 0) x = n;
//                             ^ punctuation.definition.pattern.sv
//                                ^^^ keyword.operator.andandand.sv
//                                         ^ punctuation.section.group.end.sv
    if (v matches .*) x = 0;
//                ^^ punctuation.definition.wildcard.sv
//                  ^ punctuation.section.group.end.sv
  end
endmodule
