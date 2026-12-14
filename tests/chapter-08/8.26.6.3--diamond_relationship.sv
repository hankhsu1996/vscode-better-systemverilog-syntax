// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module class_tb ();
  interface class ibase;
    pure virtual function void fn();
  endclass

  interface class ic1 extends ibase;
    pure virtual function void fn1();
  endclass

  interface class ic2 extends ibase;
    pure virtual function void fn2();
  endclass
  
  interface class ic3 extends ic1, ic2;
    pure virtual function void fn3();
  endclass
endmodule
