// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top ();

class C;
  int x;
endclass

// The grammar does not provide a way to distinguish between a parameter and a class type, so semantic analysis is needed.
int arr [ C ];
//        ^ variable.other.constant.sv

endmodule
