// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// The 'union tagged' construct is similar to an Enum in Rust. Its members resemble enum members, and a 'union tagged' can contain values based on the member type. Thus, we should annotate the member as an enum member. However, due to current grammar limitations, we can only annotate the member as 'variable.other.sv' within the 'union tagged' declaration. In the 'union tagged' assignment, though, we can annotate the member as 'variable.other.enummember.sv'.

module top ();

  union tagged {
//^^^^^ storage.type.union.sv
//      ^^^^^^ storage.modifier.tagged.sv
  void invalid;
//^^^^ storage.type.built-in.sv
  bit [3:0] valid;
} un;

initial begin
  un = tagged valid (10);
//     ^^^^^^ keyword.other.tagged.sv
//            ^^^^^ variable.other.enummember.sv
  $display(":assert: ('%p' == ''{valid:valid:10})'", un);
end

endmodule
