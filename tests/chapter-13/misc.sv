// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top ();


initial begin
  test_t();
//^^^^^^ entity.name.function.sv

end

endmodule

// A call reads the same after a keyword as anywhere else
module calls_after_keywords;
  function int depth(int n);
    return depth(n - 1);
//         ^^^^^ meta.tf-call.sv entity.name.function.sv
//              ^^^^^^^ meta.tf-call.sv
  endfunction
  initial begin
    if (ready) start();
    else retry(2);
//       ^^^^^^^^ meta.tf-call.sv
//               ^ - meta.tf-call.sv
  end
endmodule
