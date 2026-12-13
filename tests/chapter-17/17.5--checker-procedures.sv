// SYNTAX TEST "source-text.sv"

// A checker that holds a continuous assignment and each kind of always
// procedure (17.5), watching the fill level of a FIFO.
checker fifo_level_chk(logic push, logic pop, logic [3:0] level, logic clk, logic arst);
  logic [3:0] held_level, next_level;
  logic overflow, filling;

  always_latch begin
//^^^^^^^^^^^^ keyword.control.always_latch.sv
    if (!clk) begin
      held_level <= level;
//    ^^^^^^^^^^ variable.other.sv
    end
    not_full: assert (level != 4'hf);
  end

  assign filling = push & ~pop;

  always_ff @(posedge clk or posedge arst)
//^^^^^^^^^ meta.checker-body.sv keyword.control.always_ff.sv
//          ^ meta.event-control.sv punctuation.definition.event.sv
  begin
//^^^^^ keyword.control.begin.sv
    if (arst) overflow <= 1'b0;
    else if (filling && held_level == 4'hf)
      overflow <= 1'b1;
//    ^^^^^^^^ variable.other.sv
    no_overflow: assert (!overflow);
  end
//^^^ keyword.control.end.sv

  always_comb begin
//^^^^^^^^^^^ keyword.control.always_comb.sv
//            ^^^^^ keyword.control.begin.sv
    next_level = level;
//  ^^^^^^^^^^ variable.other.sv
    if (push && !pop) next_level = level + 1;
    else if (pop && !push) next_level = level - 1;
    one_step: assert (next_level != level || push == pop);
  end
endchecker : fifo_level_chk
//<---------- storage.type.checker.sv
//           ^^^^^^^^^^^^^^ entity.name.type.sv
