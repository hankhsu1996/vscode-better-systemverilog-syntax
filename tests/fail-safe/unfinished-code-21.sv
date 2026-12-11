// SYNTAX TEST "source-text.sv"

// A parenthesis or a brace left open ends at the keyword that closes the block
// around it, in a constant expression, in the condition of a path, in the
// arguments of a let and in the range list of inside. So does an argument of a
// timing check left without its closing parenthesis.

module parameter_value;
  localparam int p = (w + 1
endmodule
//<--------- storage.type.module.sv
module path_condition;
  specify
    if ((a & b (a => y) = 1;
  endspecify
//^^^^^^^^^^ storage.type.specify.sv
endmodule
//<--------- storage.type.module.sv
module timing_check_argument;
  specify
    $width(posedge clk, 10, (th
  endspecify
//^^^^^^^^^^ storage.type.specify.sv
endmodule
//<--------- storage.type.module.sv
module let_arguments;
  let l(a) = a;
  initial x = l(w
endmodule
//<--------- storage.type.module.sv
module inside_list;
  initial if (x inside {a, b
endmodule
//<--------- storage.type.module.sv
module after;
//<------ storage.type.module.sv
endmodule
