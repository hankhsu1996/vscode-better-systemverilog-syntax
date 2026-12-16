// SYNTAX TEST "source-text.sv"

// A macro with arguments called without parentheses, which is an error even
// though every argument has a default
`define TICKS(count=4, step=1, tag="tick") initial repeat (count) #step $display(tag);
module timer ();
`TICKS
//<------ entity.name.function.preprocessor.sv
endmodule
//<--------- storage.type.module.sv
