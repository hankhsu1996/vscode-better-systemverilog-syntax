// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top ();

string words [ int ];
string w [ int ];

initial begin
  words[0] = "hello";
//^^^^^ variable.other.sv
//     ^^^ meta.dimension.sv
//         ^ keyword.operator.assignment.sv
//            ^^^^^^ string.quoted.double.sv
  words[1] = "happy";
  words[2] = "world";
  $display(":assert: (('%s' == 'hello') and ('%s' == 'happy') and ('%s' == 'world'))",
    words[0], words[1], words[2]);

  w = words;
  w[1] = "sad";

  $display(":assert: (('%s' == 'hello') and ('%s' == 'happy') and ('%s' == 'world'))",
    words[0], words[1], words[2]);
  $display(":assert: (('%s' == 'hello') and ('%s' == 'sad') and ('%s' == 'world'))",
    w[0], w[1], w[2]);
end

endmodule
