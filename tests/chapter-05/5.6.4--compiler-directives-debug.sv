// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module directives();
  initial $display("At %s @ %d\n", `__FILE__, `__LINE__);
//                                 ^^^^^^^^^ entity.name.function.preprocessor.sv
//                                            ^^^^^^^^^ entity.name.function.preprocessor.sv
endmodule;
