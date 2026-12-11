// SYNTAX TEST "source-text.sv"

// A bind names a module or an interface, and after a colon the instances of
// it to bind to, or names one instance alone (23.11, A.1.4). A simple name
// alone is read as a module, as every example of 23.11 uses it, and a
// hierarchical name, which may start at $root, as an instance. The name and
// the colon may each stand on a later line.

module m;
  bind blk_m chk_m c0 (.a(x));
//     ^^^^^ entity.name.type.sv
//           ^^^^^ entity.name.type.sv
  bind blk_m : u1, $root.top.u2 chk_m c1 (.a(x));
//     ^^^^^ entity.name.type.sv
//           ^ punctuation.separator.colon.sv
//             ^^ variable.other.sv
//                 ^^^^^ variable.language.root.sv
//                       ^^^ variable.other.sv
//                           ^^ variable.other.sv
//                              ^^^^^ entity.name.type.sv
  bind $root.top.u3 chk_m c2 (.a(x));
//     ^^^^^ variable.language.root.sv
//               ^^ variable.other.sv
//                  ^^^^^ entity.name.type.sv
  bind
    blk_m chk_m c3 (.a(x));
//  ^^^^^ entity.name.type.sv
//        ^^^^^ entity.name.type.sv
  bind blk_m
    : u4 chk_m c4 (.a(x));
//  ^ punctuation.separator.colon.sv
//    ^^ variable.other.sv
  bind top.u5 chk_m c5 (.a(x));
//     ^^^ variable.other.sv
//         ^^ variable.other.sv
//            ^^^^^ entity.name.type.sv
endmodule
