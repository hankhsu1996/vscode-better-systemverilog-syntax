// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

// Intentionally invalid. The constraint_mode() method is built-in and cannot be overridden.
class a;
    rand int x;
    function int constraint_mode();
//               ^^^^^^^^^^^^^^^ entity.name.function.sv
        return 1;
    endfunction
endclass
