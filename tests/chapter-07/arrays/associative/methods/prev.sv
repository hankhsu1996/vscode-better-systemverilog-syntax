// SYNTAX TEST "source-text.sv"

module regmap_prev;
  int unsigned offset_of [string];
  string name;

  initial begin
    offset_of["status"] = 'h04;
    offset_of["ctrl"] = 'h00;

    for (int ok = offset_of.last(name); ok; ok = offset_of.prev(name))
//                          ^^^^ entity.name.function.sv
//                                                         ^^^^ entity.name.function.sv
      $display("%s at %0h", name, offset_of[name]);
  end
endmodule
