// SYNTAX TEST "source-text.sv"

// Every macro argument has a default; the call gives only the first
`define TICKS(count=4, step=1, tag="tick") initial repeat (count) #step $display(tag);
//            ^^^^^ variable.other.sv
//                 ^ keyword.operator.assignment.sv
//                  ^ constant.numeric.integer.sv
//                     ^^^^ variable.other.sv
//                             ^^^ variable.other.sv
//                                 ^^^^^^ string.quoted.double.sv
//                                                 ^^^^^^ keyword.control.repeat.sv
module timer ();
`TICKS ( 9 )
//<------ entity.name.function.preprocessor.sv
//       ^ constant.numeric.integer.sv
endmodule
