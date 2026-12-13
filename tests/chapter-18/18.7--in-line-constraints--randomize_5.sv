// SYNTAX TEST "source-text.sv"

// A restricted inline constraint, where the class has a member named like the local argument

class backoff;
    rand int slots;
    int ceiling = 2;
endclass

function int pick(backoff b, int ceiling);
    pick = b.randomize() with (slots) { slots >= ceiling / 4; slots < ceiling; };
//                       ^^^^ keyword.other.with.sv
endfunction
