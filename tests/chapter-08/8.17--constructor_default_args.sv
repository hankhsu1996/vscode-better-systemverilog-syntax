// SYNTAX TEST "source-text.sv"

// default passes on the arguments of the base class constructor, in the
// extends clause, in the constructor's own arguments and in super.new

  class reader extends source(default);
//                     ^^^^^^ entity.name.type.sv
//                           ^ punctuation.section.group.begin.sv
//                            ^^^^^^^ keyword.other.default.sv
//                                   ^ punctuation.section.group.end.sv
  endclass

  class writer extends sink(8, 2);
//                     ^^^^ entity.name.type.sv
//                          ^ constant.numeric.integer.sv
    function new(int depth, default);
//                   ^^^^^ variable.other.sv
//                          ^^^^^^^ keyword.other.default.sv
//                                 ^ punctuation.section.group.end.sv
      super.new(default);
//    ^^^^^ variable.language.super.sv
//              ^^^^^^^ keyword.other.default.sv
    endfunction
    extern function new(default);
//                      ^^^^^^^ keyword.other.default.sv
    int count;
//  ^^^ storage.type.built-in.sv
//      ^^^^^ variable.other.sv
  endclass
//^^^^^^^^ storage.type.class.sv
