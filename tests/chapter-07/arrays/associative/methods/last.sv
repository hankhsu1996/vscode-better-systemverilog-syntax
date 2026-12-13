// SYNTAX TEST "source-text.sv"

module regmap_last;
  int unsigned offset_of [string];
  string name;
  int ok;

  initial begin
    if (offset_of.last(name) == 0)
//                ^^^^ entity.name.function.sv
      $display("no registers yet");

    offset_of["status"] = 'h04;
    offset_of["ctrl"] = 'h00;
    ok = offset_of.last(name);
//                 ^^^^ entity.name.function.sv
    $display("largest name %s, result %0d", name, ok);
  end
endmodule
