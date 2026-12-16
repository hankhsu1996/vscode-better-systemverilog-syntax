// SYNTAX TEST "source-text.sv"

// Every macro argument has a default; the call gives none of them
`define TICKS(count=4, step=1, tag="tick") initial repeat (count) #step $display(tag);
module timer ();
`TICKS ( )
//<------ entity.name.function.preprocessor.sv
//     ^ punctuation.section.group.begin.sv
//       ^ punctuation.section.group.end.sv
endmodule
