// SYNTAX TEST "source-text.sv"

// A restricted inline constraint, whose identifier list stands in parentheses after with

class credit;
    rand int amount;
endclass

function int grant(credit c, int limit);
    grant = c.randomize() with (amount) { amount != 0; amount <= limit; };
//                        ^^^^ keyword.other.with.sv
endfunction
