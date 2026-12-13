// SYNTAX TEST "source-text.sv"

// A traversal method given an argument narrower than the index truncates it and returns -1.
module associative_traversal_argument();

real level [ int ];
shortint key;
int found;

initial begin
  level[ 70000 ] = 2.5;
  found = level.first( key );
//              ^^^^^ entity.name.function.sv
//                   ^ punctuation.section.group.begin.sv
//                     ^^^ variable.other.sv
  $display("%0d %0d", found, key);
end

endmodule
