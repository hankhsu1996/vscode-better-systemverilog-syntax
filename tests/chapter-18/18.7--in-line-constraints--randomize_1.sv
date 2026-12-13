// SYNTAX TEST "source-text.sv"

// A name in an unrestricted inline constraint is looked up first in the class of the object randomized

class slot;
    rand int start;
endclass

class planner;
    int budget, start;

    task place(int used, slot s, int start);
        bit ok;
        ok = s.randomize() with {start + used <= budget; start >= 0;};
//                         ^^^^ keyword.other.with.sv
    endtask
endclass
