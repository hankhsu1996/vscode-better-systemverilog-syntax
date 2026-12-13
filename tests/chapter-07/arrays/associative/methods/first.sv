// SYNTAX TEST "source-text.sv"

module regmap_first;
  int unsigned offset_of [string];
  string name;
  int ok;

  initial begin
    if (offset_of.first(name) == 0)
//                ^^^^^ entity.name.function.sv
      $display("no registers yet");

    offset_of["status"] = 'h04;
    offset_of["ctrl"] = 'h00;
    ok = offset_of.first(name);
//                 ^^^^^ entity.name.function.sv
    $display("smallest name %s, result %0d", name, ok);
  end
endmodule
