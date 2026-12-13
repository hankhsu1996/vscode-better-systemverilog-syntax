// SYNTAX TEST "source-text.sv"

class frame_cfg;
  rand bit [1:0] kind;
  rand byte unsigned length;

  constraint order_c { solve kind before length; }
//                     ^^^^^ keyword.control.solve.sv
//                           ^^^^ variable.other.sv
//                                ^^^^^^ keyword.control.before.sv
//                                       ^^^^^^ variable.other.sv
//                                             ^ punctuation.terminator.semicolon.sv
  constraint length_c {
    kind == 2'b11 -> length == 0;
//                ^^ keyword.operator.constraint.sv
    if (kind == 2'b00) length inside {[1:8]};
  }
endclass
