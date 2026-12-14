// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

class a;
    function int unsigned do_urandom(int seed);
        int unsigned x;
        x = $urandom(seed);
//          ^^^^^^^^ entity.name.function.sv
        return x;
    endfunction
endclass
