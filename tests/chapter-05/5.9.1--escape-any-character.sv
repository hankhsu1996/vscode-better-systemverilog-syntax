// SYNTAX TEST "source-text.sv"

// A backslash escapes any one character. An escape not in Table 5-1 stands
// for the character itself, and \u is no more than that. An octal escape
// takes at most three digits and a hex escape at most two.

  module escapes;
    string plain = "\q";
//                  ^^ constant.character.escape.sv
//                    ^ string.quoted.double.sv punctuation.definition.string.end.sv
    string unicode = "\u00e9";
//                    ^^ constant.character.escape.sv
//                      ^^^^ string.quoted.double.sv - constant.character.escape.sv
    string octal = "\1234";
//                  ^^^^ constant.character.escape.sv
//                      ^ string.quoted.double.sv - constant.character.escape.sv
    string hex = "\x4142";
//                ^^^^ constant.character.escape.sv
//                    ^^ string.quoted.double.sv - constant.character.escape.sv
    int after;
//  ^^^ storage.type.built-in.sv
  endmodule
