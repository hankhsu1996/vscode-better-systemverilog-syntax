// SYNTAX TEST "source-text.sv"

class fifo_fill;
    rand int level;
endclass

function int refill(fifo_fill f, int level);
    refill = f.randomize() with { level >= local::level + 4; };
//                                         ^^^^^ entity.name.namespace.sv
//                                              ^^ punctuation.separator.scope-resolution.sv
endfunction
