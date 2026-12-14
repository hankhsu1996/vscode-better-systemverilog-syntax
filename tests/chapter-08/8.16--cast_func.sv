// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module class_tb ();
  typedef enum { aaa, bbb, ccc, ddd, eee } values;
  initial begin
    values val;
    if(!$cast(val, 5))
//      ^^^^^ entity.name.function.sv
      $display("$cast failed");
    $display(val);
  end
endmodule
