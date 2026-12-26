// SYNTAX TEST "source-text.sv"

// The tokens of an instance may stand on separate lines (5.3, 5.4). Where an
// item may stand, a name alone on its line, before any comment, starts an
// instance or a declaration. The first name of a statement, such as one after
// "always" on an earlier line, has its next token on the same line, and a name
// after another token on its line belongs to what that token started.

module across_lines;
  child
//^^^^^ meta.data-declaration-or-module-instantiation.sv entity.name.type.sv
    #(.WIDTH (4))
//  ^ punctuation.definition.parameter-assignment-or-delay.sv - meta.delay.sv
//     ^^^^^ variable.parameter.sv - meta.tf-call.sv
  u_child
//^^^^^^^ meta.data-declaration-or-module-instantiation.sv variable.other.sv
    (.clk (clk));
//    ^^^ meta.named-port-connection.sv variable.parameter.sv
  logic after_child;
//^^^^^ storage.type.built-in.sv - meta.data-declaration-or-module-instantiation.sv

  child_b
//^^^^^^^ entity.name.type.sv
    u_b (.a(x));
//  ^^^ variable.other.sv - meta.tf-call.sv
//        ^ meta.named-port-connection.sv variable.parameter.sv

  child_c u_c
//^^^^^^^ entity.name.type.sv
//        ^^^ meta.data-declaration-or-module-instantiation.sv variable.other.sv
    (.a(x));
//    ^ meta.named-port-connection.sv variable.parameter.sv

  child_d // the instance follows
//^^^^^^^ entity.name.type.sv
    u_d (.a(x));
//  ^^^ variable.other.sv - meta.tf-call.sv

  child_e /* before the name */ u_e (.a(x));
//^^^^^^^ entity.name.type.sv
//                              ^^^ variable.other.sv - meta.tf-call.sv

  generate
    child
//  ^^^^^ entity.name.type.sv
      #(4) u_gen (.a(x));
//    ^ punctuation.definition.parameter-assignment-or-delay.sv - meta.delay.sv
//         ^^^^^ variable.other.sv - meta.tf-call.sv
  endgenerate

  if (1) begin : g_blk
    child
//  ^^^^^ entity.name.type.sv
      #(4) u_blk (.a(x));
//    ^ punctuation.definition.parameter-assignment-or-delay.sv - meta.delay.sv
//         ^^^^^ variable.other.sv - meta.tf-call.sv
  end

  if (1) begin
    child
//  ^^^^^ entity.name.type.sv
      u_late (.a(x));
//    ^^^^^^ variable.other.sv - meta.tf-call.sv
  end

  if (1) begin
    : g_late
//  ^ punctuation.separator.colon.sv
//    ^^^^^^ variable.other.block.sv
  end

  if (1) begin
    // the label follows
    : g_later
//    ^^^^^^^ variable.other.block.sv
  end

  bind tgt child
//         ^^^^^ entity.name.type.sv
    #(4) u_bind (.a(x));
//  ^ punctuation.definition.parameter-assignment-or-delay.sv - meta.delay.sv
//       ^^^^^^ variable.other.sv - meta.tf-call.sv
  bind top.u_dut
//         ^^^^^ variable.other.sv - entity.name.type.sv
    chk u_hier (.*);
//  ^^^ entity.name.type.sv
//      ^^^^^^ variable.other.sv
  bind tgt : u_one, u_two
//                  ^^^^^ variable.other.sv - entity.name.type.sv
    chk u_list (.*);
//  ^^^ entity.name.type.sv
  bind top.u_arr[0] chk u_sel (.*);
//                  ^^^ entity.name.type.sv
//                      ^^^^^ variable.other.sv
  bind tgt : u_arr[1] chk u_lsel (.*);
//                    ^^^ entity.name.type.sv
  bind top /* the instance */ .u_dut chk u_cmt (.*);
//                             ^^^^^ variable.other.sv
//                                   ^^^ entity.name.type.sv
  bind top
    .u_dut chk u_brk (.*);
//   ^^^^^ variable.other.sv
//         ^^^ entity.name.type.sv

  case (MODE)
    default:
      child
//    ^^^^^ entity.name.type.sv
        #(4) u_case (.a(x));
//      ^ punctuation.definition.parameter-assignment-or-delay.sv - meta.delay.sv
//           ^^^^^^ variable.other.sv - meta.tf-call.sv
    1:
      g_one: begin
//    ^^^^^ variable.other.block.sv
      end
    TWO
//  ^^^ - entity.name.type.sv
      : child u_two (.a(x));
//    ^ punctuation.separator.colon.sv
//      ^^^^^ entity.name.type.sv
  endcase

  always @(posedge clk)
    q <= d;
//  ^ variable.other.sv - meta.data-declaration-or-module-instantiation.sv
  always @(posedge clk)
    q <= d
//       ^ variable.other.sv - meta.data-declaration-or-module-instantiation.sv
      | e;
  initial begin
    q = 1;
//  ^ variable.other.sv - meta.data-declaration-or-module-instantiation.sv
    run();
//  ^^^ entity.name.function.sv - meta.data-declaration-or-module-instantiation.sv
    finish_up;
//  ^^^^^^^^^ variable.other.sv - meta.data-declaration-or-module-instantiation.sv
  end
  a_ok: assert property (q);
//^^^^ - entity.name.type.sv

  always_ff @(posedge clk)
    cnt /* saturating */ <= cnt + 1;
//  ^^^ variable.other.sv - entity.name.type.sv
//                       ^^ keyword.operator.assignment.sv
  cls /* a class */ #(8)::word_t v_scoped;
//                      ^^ punctuation.separator.scope-resolution.sv - meta.data-declaration-or-module-instantiation.sv
  logic latch_en /* the name of a variable */;
//      ^^^^^^^^ - entity.name.type.sv
  wire [2:0] amount
//           ^^^^^^ - entity.name.type.sv
    = 3'd3;
//  ^ - meta.data-declaration-or-module-instantiation.sv
  `ASSERT(a_check,
    rst_n
//  ^^^^^ - entity.name.type.sv
    |=> q)
//  ^^^ - meta.data-declaration-or-module-instantiation.sv
endmodule

interface across_lines_if;
  child_if
//^^^^^^^^ entity.name.type.sv
    u_if (.a(x));
//  ^^^^ variable.other.sv - meta.tf-call.sv
  child_if #(2) u_if2 (.a(x));
//         ^ punctuation.definition.parameter-assignment-or-delay.sv
//              ^^^^^ variable.other.sv - meta.tf-call.sv
endinterface

program across_lines_prg;
  chk_c u_pc (a);
//      ^^^^ variable.other.sv - meta.tf-call.sv
endprogram

checker across_lines_chk;
  sub_chk
//^^^^^^^ entity.name.type.sv
    u_sub (a);
//  ^^^^^ variable.other.sv - meta.tf-call.sv
endchecker

// The end of its line ends the macro text, so the name before it is its last
// token
`define RESET_NAME rst_n
//                 ^^^^^ variable.other.sv - entity.name.type.sv
`define RESET_NAME_LATE \
  rst_n
//^^^^^ variable.other.sv - entity.name.type.sv
