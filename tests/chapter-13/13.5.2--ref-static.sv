// SYNTAX TEST "source-text.sv"

// A port of a subroutine passed by reference may be const, and may be static
// (13.5.2, A.2.7).

function void f(const ref int a, ref static int b, const ref static int c);
//                                   ^^^^^^ storage.modifier.static.sv
//                                                           ^^^^^^ storage.modifier.static.sv
endfunction
