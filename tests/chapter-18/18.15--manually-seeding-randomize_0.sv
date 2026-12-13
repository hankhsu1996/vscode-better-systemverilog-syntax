// SYNTAX TEST "source-text.sv"

// An object seeds its own random number generator from a method other than new

class dice;
    local int unsigned rolls;
    rand bit [2:0] face;
    constraint legal_c { face inside {[1:6]}; }

    function void restart(int unsigned s);
//                ^^^^^^^ entity.name.function.sv
        rolls = 0;
        this.srandom(s * 7 + 1);
//           ^^^^^^^ entity.name.function.sv
    endfunction
endclass
