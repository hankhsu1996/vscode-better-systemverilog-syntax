// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// Intentionally invalid. Instantiating an interface class.
module class_tb ();
  interface class ihello;
    pure virtual function void hello();
  endclass

  ihello obj;

  initial begin
    obj = new;
//        ^^^ entity.name.function.sv
  end
endmodule
