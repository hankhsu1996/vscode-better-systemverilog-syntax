// SYNTAX TEST "source-text.sv"

package relay;
  export *::*;
//^^^^^^ keyword.control.export.sv
//       ^ keyword.operator.wildcard.sv
//        ^^ punctuation.separator.scope-resolution.sv
//          ^ keyword.operator.wildcard.sv
//           ^ punctuation.terminator.semicolon.sv
  export base::*;
//       ^^^^ entity.name.namespace.sv
//           ^^ punctuation.separator.scope-resolution.sv
//             ^ keyword.operator.wildcard.sv
endpackage
// <---------- storage.type.package.sv
