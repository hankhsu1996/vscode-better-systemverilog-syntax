// SYNTAX TEST "source-text.sv"

// An anonymous program carries its own meta scope, from the ";" that tells it
// from a program declaration to its endprogram. The "program" before it stands
// outside, as it does before the name of a program declaration.

  package p;
    program;
//  ^^^^^^^ storage.type.program.sv - meta.program-header.sv meta.anonymous-program.sv
//         ^ meta.anonymous-program.sv punctuation.terminator.semicolon.sv
      task t; endtask
//    ^^^^ meta.anonymous-program.sv storage.type.task.sv
    endprogram
//  ^^^^^^^^^^ meta.anonymous-program.sv storage.type.program.sv
    t_word x;
//  ^^^^^^ meta.package-body.sv - meta.anonymous-program.sv meta.program-declaration.sv
  endpackage

  program
    ;
//  ^ meta.anonymous-program.sv - meta.program-declaration.sv
  endprogram
