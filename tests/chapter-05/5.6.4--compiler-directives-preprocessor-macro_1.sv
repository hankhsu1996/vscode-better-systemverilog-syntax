// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top();
int a = `VAR_1 + `VAR_2;
//      ^^^^^^ meta.preprocessor.macro-name.sv
//               ^^^^^^ meta.preprocessor.macro-name.sv
initial begin
    if (a == 7)
    $display(":assert:(True)");
    else
    $display(":assert:(False)");
end

endmodule
