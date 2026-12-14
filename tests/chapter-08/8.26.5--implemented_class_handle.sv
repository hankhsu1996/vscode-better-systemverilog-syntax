// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module class_tb ();
  interface class ihello;
    pure virtual function void hello();
  endclass
  
  class Hello implements ihello;
    virtual function void hello();
      $display("hello world");
    endfunction
  endclass

  Hello obj;
  ihello iobj;

  initial begin
    obj = new;
    iobj = obj;
  end
endmodule
