// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module identifiers();

  reg \busa+index ;
//    ^^^^^^^^^^^ variable.other.sv
  reg \-clock ;
//    ^^^^^^^ variable.other.sv
  reg \***error-condition*** ;
//    ^^^^^^^^^^^^^^^^^^^^^^ variable.other.sv
  reg \net1/\net2 ;
//    ^^^^^^^^^^^ variable.other.sv
  reg \{a,b} ;
//    ^^^^^^ variable.other.sv
  reg \a*(b+c) ;
//    ^^^^^^^^ variable.other.sv

endmodule
