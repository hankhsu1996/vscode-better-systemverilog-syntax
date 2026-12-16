// SYNTAX TEST "source-text.sv"

// C linkage names in DPI import and export declarations
// (35.4, 35.5.4, A.2.6).

module dpi_imports;

  // Ordinary linkage identifiers

  import "DPI-C" c_add = function int add(int a);
//               ^^^^^ variable.other.sv
//                     ^ keyword.operator.assignment.sv

  import "DPI-C" context c_wait = task wait_for(int n);
//               ^^^^^^^ storage.modifier.context.sv
//                       ^^^^^^ variable.other.sv
//                              ^ keyword.operator.assignment.sv

  import "DPI-C" pure function int sq(int a);
//               ^^^^ storage.modifier.pure.sv


  // Imported functions

  import "DPI-C" \c_sub = function int sub(int a);
//               ^^^^^^ variable.other.sv
//                      ^ keyword.operator.assignment.sv

  import "DPI-C" \wire = function int \wire (int x);
//               ^^^^^ variable.other.sv
//                     ^ keyword.operator.assignment.sv
//                                    ^^^^^ entity.name.function.sv


  // Pure imported functions

  import "DPI-C" pure \c_square = function int square(int a);
//               ^^^^ storage.modifier.pure.sv
//                    ^^^^^^^^^ variable.other.sv
//                              ^ keyword.operator.assignment.sv

  import "DPI-C" pure \logic = function int get_logic(int a);
//               ^^^^ storage.modifier.pure.sv
//                    ^^^^^^ variable.other.sv
//                           ^ keyword.operator.assignment.sv


  // Context imported functions

  import "DPI-C" context \c_read = function int read_value();
//               ^^^^^^^ storage.modifier.context.sv
//                       ^^^^^^^ variable.other.sv
//                               ^ keyword.operator.assignment.sv

  import "DPI-C" context \module = function int get_module();
//               ^^^^^^^ storage.modifier.context.sv
//                       ^^^^^^^ variable.other.sv
//                               ^ keyword.operator.assignment.sv


  // Imported tasks

  import "DPI-C" \c_delay = task delay_for(int n);
//               ^^^^^^^^ variable.other.sv
//                        ^ keyword.operator.assignment.sv

  import "DPI-C" \begin = task start_test();
//               ^^^^^^ variable.other.sv
//                      ^ keyword.operator.assignment.sv


  // Context imported tasks

  import "DPI-C" context \c_run = task run_test();
//               ^^^^^^^ storage.modifier.context.sv
//                       ^^^^^^ variable.other.sv
//                              ^ keyword.operator.assignment.sv

  import "DPI-C" context \end = task end_test();
//               ^^^^^^^ storage.modifier.context.sv
//                       ^^^^ variable.other.sv
//                            ^ keyword.operator.assignment.sv

endmodule



module dpi_exports;

  function int get_value();
    return 0;
  endfunction

  function int get_output();
    return 0;
  endfunction

  task set_value();
  endtask

  task set_input();
  endtask


  // Exported functions

  export "DPI-C" \c_get = function get_value;
//               ^^^^^^ variable.other.sv
//                      ^ keyword.operator.assignment.sv
//                                 ^^^^^^^^^ entity.name.function.sv

  export "DPI-C" \output = function get_output;
//               ^^^^^^^ variable.other.sv
//                       ^ keyword.operator.assignment.sv
//                                  ^^^^^^^^^^ entity.name.function.sv


  // Exported tasks

  export "DPI-C" \c_set = task set_value;
//               ^^^^^^ variable.other.sv
//                      ^ keyword.operator.assignment.sv
//                             ^^^^^^^^^ entity.name.function.sv

  export "DPI-C" \input = task set_input;
//               ^^^^^^ variable.other.sv
//                      ^ keyword.operator.assignment.sv
//                             ^^^^^^^^^ entity.name.function.sv

endmodule



module dpi_whitespace;

  import "DPI-C" \event /* comment */ = function int get_event();
//               ^^^^^^ variable.other.sv
//                                    ^ keyword.operator.assignment.sv

  import "DPI-C"
    \checker
//  ^^^^^^^^ variable.other.sv
    = function int get_checker();
//  ^ keyword.operator.assignment.sv

endmodule
