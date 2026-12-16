// SYNTAX TEST "source-text.sv"

// The coverage system functions, with their macro arguments and a scope named
// by a module name or by a hierarchical path from $root

module alu;
endmodule

module bench;
  int unsigned status;
  real pct;
  alu lane_a();
  alu lane_b();

  initial begin
    $set_coverage_db_name("bench_run.cdb");
    status = $coverage_control(`SV_COV_START, `SV_COV_STATEMENT, `SV_COV_MODULE, "alu");
//           ^^^^^^^^^^^^^^^^^ entity.name.function.sv
//                             ^^^^^^^^^^^^^ entity.name.function.preprocessor.sv
//                                            ^^^^^^^^^^^^^^^^^ entity.name.function.preprocessor.sv
//                                                               ^^^^^^^^^^^^^^ entity.name.function.preprocessor.sv
//                                                                               ^^^^^ string.quoted.double.sv
    status = $coverage_control(`SV_COV_CHECK, `SV_COV_FSM_STATE, `SV_COV_HIER, $root.bench.lane_b);
//           ^^^^^^^^^^^^^^^^^ entity.name.function.sv
//                             ^^^^^^^^^^^^^ entity.name.function.preprocessor.sv
//                                            ^^^^^^^^^^^^^^^^^ entity.name.function.preprocessor.sv
//                                                               ^^^^^^^^^^^^ entity.name.function.preprocessor.sv
//                                                                             ^^^^^ variable.language.root.sv
//                                                                                   ^^^^^ variable.other.sv
//                                                                                         ^^^^^^ variable.other.sv
    status = $coverage_control(`SV_COV_STOP, `SV_COV_ASSERTION, `SV_COV_HIER, $root);
//           ^^^^^^^^^^^^^^^^^ entity.name.function.sv
//                             ^^^^^^^^^^^^ entity.name.function.preprocessor.sv
//                                           ^^^^^^^^^^^^^^^^^ entity.name.function.preprocessor.sv
//                                                              ^^^^^^^^^^^^ entity.name.function.preprocessor.sv
//                                                                            ^^^^^ variable.language.root.sv
    status = $coverage_control(`SV_COV_RESET, `SV_COV_STATEMENT, `SV_COV_MODULE, $root.bench.lane_a);
    pct = $coverage_get(`SV_COV_TOGGLE, `SV_COV_MODULE, "alu");
    status = $coverage_get_max(`SV_COV_ASSERTION, `SV_COV_HIER, $root.bench);
    status = $coverage_save(`SV_COV_TOGGLE, "lane_snapshot");
    status = $coverage_merge(`SV_COV_STATEMENT, "nightly");
    $load_coverage_db("bench_run.cdb");
    pct = $get_coverage();
  end
endmodule
