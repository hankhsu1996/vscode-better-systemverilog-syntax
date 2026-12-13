// SYNTAX TEST "source-text.sv"

  specify
//^^^^^^^ storage.type.specify.sv
    specparam hold_en = 12;
//  ^^^^^^^^^ storage.modifier.specparam.sv
//            ^^^^^^^ variable.other.constant.sv
    $hold(negedge clk_n, en, hold_en);
//  ^^^^^ keyword.other.hold.sv
//        ^^^^^^^ keyword.other.negedge.sv
    specparam out_lh = 4, out_hl = 6;
//            ^^^^^^ variable.other.constant.sv
//                        ^^^^^^ variable.other.constant.sv
    (en => dout) = (out_lh, out_hl);
//      ^^ keyword.operator.parallel-path.sv
//                  ^^^^^^ variable.other.constant.sv
  endspecify
//^^^^^^^^^^ storage.type.specify.sv
