// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module class_tb ();
  interface class ihello;
    typedef int int_t;
    pure virtual function void hello(int_t val);
  endclass
  
  class Hello implements ihello;
    virtual function void hello(ihello::int_t val);
      $display(":assert:(%d == 12)", val);
    endfunction
  endclass

  Hello obj;

  initial begin
    obj = new;
    obj.hello(12);
  end
endmodule
