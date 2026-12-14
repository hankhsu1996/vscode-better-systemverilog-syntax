// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

class a;
    function int do_randomize();
        int x, success;
        success = std::randomize(x);
//                ^^^ entity.name.namespace.sv
//                   ^^ punctuation.separator.scope-resolution.sv
//                     ^^^^^^^^^ entity.name.function.sv

        return success;
    endfunction
endclass
