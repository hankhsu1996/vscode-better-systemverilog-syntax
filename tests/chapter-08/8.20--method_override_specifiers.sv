// SYNTAX TEST "source-text.sv"

// The :initial, :extends and :final specifiers of a method, and what follows
// them

  class shape extends base;
    virtual function :initial :final void draw();
//                   ^ punctuation.separator.colon.sv
//                    ^^^^^^^ storage.modifier.initial.sv
//                            ^ punctuation.separator.colon.sv
//                             ^^^^^ storage.modifier.final.sv
//                                   ^^^^ storage.type.built-in.sv
//                                        ^^^^ entity.name.function.sv
    endfunction
    task :extends move();
//       ^ punctuation.separator.colon.sv
//        ^^^^^^^ storage.modifier.extends.sv
//                ^^^^ entity.name.function.sv
    endtask
    pure virtual function :initial int area();
//                        ^ punctuation.separator.colon.sv
//                         ^^^^^^^ storage.modifier.initial.sv
//                                 ^^^ storage.type.built-in.sv
//                                     ^^^^ entity.name.function.sv
    extern function :extends :final void resize();
//                  ^ punctuation.separator.colon.sv
//                   ^^^^^^^ storage.modifier.extends.sv
//                           ^ punctuation.separator.colon.sv
//                            ^^^^^ storage.modifier.final.sv
//                                       ^^^^^^ entity.name.function.sv
    int sides;
//  ^^^ storage.type.built-in.sv
//      ^^^^^ variable.other.sv
  endclass
//^^^^^^^^ storage.type.class.sv
