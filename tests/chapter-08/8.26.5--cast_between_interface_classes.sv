// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module class_tb ();
  interface class ihello;
    pure virtual function void hello();
  endclass

  interface class itest;
    pure virtual function void test();
  endclass
  
  class Hello implements ihello, itest;
    virtual function void hello();
      $display("hello world");
    endfunction
    virtual function void test();
      $display("test");
    endfunction
  endclass

  Hello obj;
  ihello ih_ref;
  itest it_ref;

  initial begin
    obj = new;
    ih_ref = obj;
    $cast(it_ref, ih_ref);
  end
endmodule
