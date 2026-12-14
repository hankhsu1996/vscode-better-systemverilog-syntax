// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// Intentionally invalid. Blocking assignments within expression must be enclosed in parentheses.
module top();

int a;
int b;
int c;

initial begin
  a = b = c = 5;
end

endmodule
