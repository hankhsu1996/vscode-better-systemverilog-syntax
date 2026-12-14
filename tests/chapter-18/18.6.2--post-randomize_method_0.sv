// SYNTAX TEST "source-text.sv"
//
// SPDX-FileCopyrightText: 2020 The Symbiflow Authors
// SPDX-FileCopyrightText: 2024 Shou-Li Hsu
// SPDX-License-Identifier: ISC AND MIT

class a;
    rand int b;
    int d;

    constraint c { b == 5; }
    function void post_randomize();
//                ^^^^^^^^^^^^^^ entity.name.function.sv
        d = 20;
    endfunction
endclass
