// SYNTAX TEST "source-text.sv"

module regmap_next;
  int unsigned offset_of [string];
  string name;

  initial begin
    offset_of["status"] = 'h04;
    offset_of["ctrl"] = 'h00;

    for (int ok = offset_of.first(name); ok; ok = offset_of.next(name))
//                          ^^^^^ entity.name.function.sv
//                                                          ^^^^ entity.name.function.sv
      $display("%s at %0h", name, offset_of[name]);
  end
endmodule
