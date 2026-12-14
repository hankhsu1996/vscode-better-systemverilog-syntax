// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// Intentionally invalid. The rand_mode() method is built-in and cannot be overridden.
class a1;
    rand int x;
    function int rand_mode();
//               ^^^^^^^^^ entity.name.function.sv
        return 1;
    endfunction
endclass
