// SYNTAX TEST "source-text.sv"

module regmap_exists;
  int unsigned offset_of [string];

  function automatic int unsigned lookup(string name);
    if (offset_of.exists(name))
//                ^^^^^^ entity.name.function.sv
      return offset_of[name];
    return '1;
  endfunction

  initial begin
    offset_of["ctrl"] = 'h00;
    if (!offset_of.exists("status"))
//                 ^^^^^^ entity.name.function.sv
      offset_of["status"] = 'h04;
    $display("ctrl sits at %0h", lookup("ctrl"));
  end
endmodule
