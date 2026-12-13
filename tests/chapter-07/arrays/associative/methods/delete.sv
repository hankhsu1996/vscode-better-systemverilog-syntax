// SYNTAX TEST "source-text.sv"

module regmap_delete;
  int unsigned offset_of [string];

  task automatic retire(input string name);
    offset_of.delete(name);
//            ^^^^^^ entity.name.function.sv
  endtask

  initial begin
    offset_of["ctrl"] = 'h00;
    offset_of["irq_mask"] = 'h0c;
    offset_of["scratch"] = 'h1c;
    retire("scratch");
    offset_of.delete("irq_mask");
//            ^^^^^^ entity.name.function.sv
    $display("%0d registers left", offset_of.num());
    offset_of.delete;
//            ^^^^^^ entity.name.function.sv
  end
endmodule
