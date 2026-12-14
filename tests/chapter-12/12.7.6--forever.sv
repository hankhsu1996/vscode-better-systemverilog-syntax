// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module foreach_tb ();
  initial begin
    forever begin : loop
//  ^^^^^^^ keyword.control.forever.sv
      disable loop;
    end
  end
endmodule
