// SYNTAX TEST "source-text.sv"

function int build_word();
    int acc;
    randsequence( word )
//  ^^^^^^^^^^^^ keyword.control.randsequence.sv
//              ^ punctuation.section.group.begin.sv
//                ^^^^ variable.other.sv
//                     ^ punctuation.section.group.end.sv
        word : stem vowel coda;
//      ^^^^ variable.other.sv
//           ^ punctuation.separator.colon.sv
//             ^^^^ variable.other.sv
//                  ^^^^^ variable.other.sv
//                        ^^^^ variable.other.sv
//                            ^ punctuation.terminator.semicolon.sv
        coda : { acc = acc * 10 + 4; };
        stem : { acc = acc * 10 + 1; };
//      ^^^^ variable.other.sv
//           ^ punctuation.separator.colon.sv
//               ^^^ variable.other.sv
//                     ^^^ variable.other.sv
//                           ^^ constant.numeric.integer.sv
        vowel : { acc = acc * 10 + 7; };
    endsequence
//  ^^^^^^^^^^^ keyword.control.endsequence.sv
    return acc;
endfunction

module top;
   int code;
   initial begin
      code = build_word();
      $display("word code %0d", code);
   end
endmodule
