// SYNTAX TEST "source-text.sv"

// A class declared :final cannot be extended

  class :final leaf extends base;
//      ^ punctuation.separator.colon.sv
//       ^^^^^ storage.modifier.final.sv
//             ^^^^ entity.name.type.sv
//                  ^^^^^^^ storage.modifier.extends.sv
//                          ^^^^ entity.name.type.sv
  endclass
//^^^^^^^^ storage.type.class.sv
