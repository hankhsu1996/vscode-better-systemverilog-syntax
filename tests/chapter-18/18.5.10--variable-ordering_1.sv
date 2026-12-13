// SYNTAX TEST "source-text.sv"

// A randc variable is always solved first, so it may not be ordered with solve before

class frame_cfg;
  rand bit [1:0] kind;
  randc byte unsigned length;
//^^^^^ storage.modifier.randc.sv

  constraint order_c { solve kind before length; }
//                     ^^^^^ keyword.control.solve.sv
//                                ^^^^^^ keyword.control.before.sv
//                                       ^^^^^^ variable.other.sv
  constraint length_c {
    kind == 2'b11 -> length == 0;
    if (kind == 2'b00) length inside {[1:8]};
  }
endclass
