// SYNTAX TEST "source-text.sv"

// The arguments of new, a value range in brackets, a concatenation that
// starts a coverpoint and the bins of a coverpoint, each left unfinished, end
// where the block or the coverpoint around them ends. An unfinished coverpoint
// or cross, and anything left open inside one, ends where the next coverpoint
// or cross starts, with or without a label.

module unfinished_new;
  initial begin
    obj = new(3
  end
//^^^ keyword.control.end.sv - meta.class-new.sv
  initial x = 1;
//^^^^^^^ keyword.control.initial.sv - meta.seq-block.sv
endmodule

module unfinished_value_range;
  initial begin
    if (x inside {[1:
  end
  initial x = 1;
//^^^^^^^ keyword.control.initial.sv - meta.seq-block.sv
endmodule

module unfinished_coverpoint;
  covergroup cg1;
    c1: coverpoint {a,
  endgroup
//^^^^^^^^ storage.type.covergroup.sv - meta.concatenation.sv
  covergroup cg2;
    c4: coverpoint a {
      bins z = {1};
    c5: coverpoint b;
//      ^^^^^^^^^^ storage.type.coverpoint.sv - meta.bins-or-empty.sv
  endgroup
  covergroup cg3;
    coverpoint a {
      bins z = {1};
    coverpoint b;
//  ^^^^^^^^^^ storage.type.coverpoint.sv - meta.bins-or-empty.sv
    x1: cross a, b
    x2: cross a, b;
//    ^ punctuation.separator.colon.sv
  endgroup
  covergroup cg4;
    coverpoint a {
      bins z = {1}
    c6: coverpoint b;
//      ^^^^^^^^^^ storage.type.coverpoint.sv - meta.bins.sv
    x3: cross a, b {
      bins s = binsof(a);
    c7: coverpoint c;
//      ^^^^^^^^^^ storage.type.coverpoint.sv - meta.cross-body.sv
    c8: coverpoint {a,
    c9: coverpoint d;
//      ^^^^^^^^^^ storage.type.coverpoint.sv - meta.concatenation.sv
  endgroup
endmodule
