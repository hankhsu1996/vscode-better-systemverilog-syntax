// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

  mailbox #(string) m;
//^^^^^^^ entity.name.type.sv
//        ^ punctuation.definition.parameter-assignment-or-delay.sv
//         ^ punctuation.section.group.begin.sv
//          ^^^^^^ storage.type.built-in.sv
//                ^ punctuation.section.group.end.sv
//                  ^ variable.other.sv
//                   ^ punctuation.terminator.semicolon.sv


initial begin
  string msg = "abc";
  string r;
  string r_peek;
  m = new();
//    ^^^ entity.name.function.sv
  m.put(msg);
//  ^^^ entity.name.function.sv
  m.peek(r_peek);
//  ^^^^ entity.name.function.sv
  $display(":assert: (%d == 1)", m.num());
  m.get(r);
//  ^^^ entity.name.function.sv
  $display(":assert: ('%s' == '%s')", r, r_peek);
end

endmodule
