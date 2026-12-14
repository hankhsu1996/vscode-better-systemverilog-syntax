// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();

mailbox #(string) m;

initial begin
  string msg = "abc";
  string r;
  string r_peek;
  int i;
  m = new();
  i = m.try_put(msg);
//      ^^^^^^^ entity.name.function.sv
  m.peek(r_peek);
  $display(":assert: (%d == 1)", m.num());
  i = m.try_get(r);
//      ^^^^^^^ entity.name.function.sv
  $display(":assert: ('%s' == '%s')", r, r_peek);
end

endmodule
