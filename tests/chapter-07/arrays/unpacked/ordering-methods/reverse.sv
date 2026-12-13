// SYNTAX TEST "source-text.sv"

module ordering_reverse();

string headings[] = { "north", "east", "south", "west" };

initial begin
  headings.reverse;
//         ^^^^^^^ entity.name.function.sv
  $display("%s then %s", headings[0], headings[3]);
end

endmodule
