// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

module top #(type T = real);
//         ^^^^^^^^^^^^^^^^ meta.parameter-port-list.sv
//           ^^^^ storage.type.type.sv
//                ^ entity.name.type.sv
//                  ^ keyword.operator.assignment.sv
//                    ^^^^ storage.type.built-in.sv
endmodule
