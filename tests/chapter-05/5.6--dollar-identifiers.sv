// SYNTAX TEST "source-text.sv"
//
// Copyright (c) 2026 WhiteePronx
// SPDX-License-Identifier: MIT

/*
:name: dollar-identifiers
:description: Simple identifiers containing internal and trailing dollar signs
:tags: 5.6
*/

package pack$$age$$;
//      ^^^^^^^^^^^ entity.name.namespace.sv

  typedef int t_da$$ta$$;
//            ^^^^^^^^^^ entity.name.type.sv

  typedef int data$$word_t;
//            ^^^^^^^^^^^^ entity.name.type.sv

  parameter data$$word_t PA$$RAM$$ = 10;
//          ^^^^^^^^^^^^ entity.name.type.sv
//                       ^^^^^^^^^ variable.other.constant.sv

  class ba$$se$$;
//      ^^^^^^^^ entity.name.type.sv

    t_da$$ta$$ mem$$ber$$;
//  ^^^^^^^^^^ entity.name.type.sv
//             ^^^^^^^^^^ variable.other.sv

    function t_da$$ta$$ meth$$od$$();
//           ^^^^^^^^^^ entity.name.type.sv
//                      ^^^^^^^^^^ entity.name.function.sv - meta.tf-call.sv

      return mem$$ber$$;
//           ^^^^^^^^^^ variable.other.sv

    endfunction : meth$$od$$
//                ^^^^^^^^^^ entity.name.function.sv

  endclass : ba$$se$$
//           ^^^^^^^^ entity.name.type.sv

  class de$$rived$$ extends ba$$se$$;
//      ^^^^^^^^^^^ entity.name.type.sv
//                          ^^^^^^^^ entity.name.type.sv

  endclass : de$$rived$$
//           ^^^^^^^^^^^ entity.name.type.sv

  function t_da$$ta$$ func$$tion$$(
//         ^^^^^^^^^^ entity.name.type.sv
//                    ^^^^^^^^^^^^ entity.name.function.sv - meta.tf-call.sv
    input int arg$$ument$$
//            ^^^^^^^^^^^^ variable.other.sv
  );

    return arg$$ument$$;
//         ^^^^^^^^^^^^ variable.other.sv

  endfunction : func$$tion$$
//              ^^^^^^^^^^^^ entity.name.function.sv

endpackage : pack$$age$$
//           ^^^^^^^^^^^ entity.name.namespace.sv



module ident$$ifiers$$ #(
//     ^^^^^^^^^^^^^^^ entity.name.type.sv
  parameter int parameter$$ = 5,
//              ^^^^^^^^^^^ variable.other.constant.sv
  parameter int PARA$$METER$$ = 5
//              ^^^^^^^^^^^^^ variable.other.constant.sv
) (
  input  logic input$$,
//             ^^^^^^^ variable.other.sv
  input  logic in$$put$$,
//             ^^^^^^^^^ variable.other.sv
  output logic output$$,
//             ^^^^^^^^ variable.other.sv
  output logic out$$put$$
//             ^^^^^^^^^^ variable.other.sv
);

  reg var$$iable;
//    ^^^^^^^^^^ variable.other.sv

  reg var$$iable$;
//    ^^^^^^^^^^^ variable.other.sv

  reg var$$iable$$;
//    ^^^^^^^^^^^^ variable.other.sv

  reg CONS$$TANT$;
//    ^^^^^^^^^^^ variable.other.constant.sv

  reg CONS$$TANT$$;
//    ^^^^^^^^^^^^ variable.other.constant.sv

  assign output$$ = input$$;
//       ^^^^^^^^ variable.other.sv
//                  ^^^^^^^ variable.other.sv

  assign out$$put$$ = in$$put$$;
//       ^^^^^^^^^^ variable.other.sv
//                    ^^^^^^^^^ variable.other.sv

  assign var$$iable$$ = CONS$$TANT$$;
//       ^^^^^^^^^^^^ variable.other.sv
//                      ^^^^^^^^^^^^ variable.other.constant.sv

  localparam int localparam$$ = 1;
//               ^^^^^^^^^^^^ variable.other.constant.sv

  assign var$$iable$ = pack$$age$$::func$$tion$$(input$$);
//       ^^^^^^^^^^^ variable.other.sv
//                     ^^^^^^^^^^^ entity.name.namespace.sv
//                                  ^^^^^^^^^^^^ meta.tf-call.sv entity.name.function.sv
//                                               ^^^^^^^ variable.other.sv

  import pack$$age$$::PA$$RAM$$;
//       ^^^^^^^^^^^ entity.name.namespace.sv
//                    ^^^^^^^^^ variable.other.constant.sv

  import pack$$age$$::func$$tion$$;
//       ^^^^^^^^^^^ entity.name.namespace.sv
//                    ^^^^^^^^^^^^ entity.name.function.sv

  import pack$$age$$::t_da$$ta$$;
//       ^^^^^^^^^^^ entity.name.namespace.sv
//                    ^^^^^^^^^^ entity.name.type.sv

  import pack$$age$$::data$$word_t;
//       ^^^^^^^^^^^ entity.name.namespace.sv
//                    ^^^^^^^^^^^^ entity.name.type.sv

  pack$$age$$::ba$$se$$ ob$$ject$$;
//^^^^^^^^^^^ entity.name.namespace.sv
//             ^^^^^^^^ entity.name.type.sv
//                      ^^^^^^^^^^ variable.other.sv

  initial begin
    ob$$ject$$ = new();
//  ^^^^^^^^^^ variable.other.sv

    ob$$ject$$.mem$$ber$$ = PA$$RAM$$;
//  ^^^^^^^^^^ variable.other.sv
//             ^^^^^^^^^^ variable.other.sv
//                          ^^^^^^^^^ variable.other.constant.sv

    $display(ob$$ject$$.meth$$od$$());
//           ^^^^^^^^^^ variable.other.sv
//                      ^^^^^^^^^^ entity.name.function.sv
  end

  clocking clock$$ing$$ @(posedge input$$);
//         ^^^^^^^^^^^^ variable.other.sv
//                                ^^^^^^^ variable.other.sv

  endclocking : clock$$ing$$
//              ^^^^^^^^^^^^ variable.other.sv

  t_da$$ta$$ da$$ta_a$$;
//^^^^^^^^^^ entity.name.type.sv
//           ^^^^^^^^^^ variable.other.sv

  data$$word_t da$$ta_b$$;
//^^^^^^^^^^^^ entity.name.type.sv
//             ^^^^^^^^^^ variable.other.sv

  int da$$ta_t$$;
//    ^^^^^^^^^^ variable.other.sv

endmodule : ident$$ifiers$$
//          ^^^^^^^^^^^^^^^ entity.name.type.sv
