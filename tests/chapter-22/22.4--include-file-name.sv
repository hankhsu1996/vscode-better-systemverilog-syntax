// SYNTAX TEST "source-text.sv"

// The file name of an include is a quoted name or a name in angle brackets,
// and only a comment may follow it on its line (22.4). In a macro it may be a
// formal argument, which a use of the macro replaces.

`include "defs.svh"
//<-------- keyword.control.include.sv
//       ^^^^^^^^^^ string.quoted.double.sv

`include <defs.svh>
//<-------- keyword.control.include.sv
//       ^^^^^^^^^^ string.quoted.angle.include.sv

`include "defs.svh" // not "other.svh"
//       ^^^^^^^^^^ string.quoted.double.sv - comment
//                  ^^^^^^^^^^^^^^^^^^ comment.line.sv - string

`include <defs.svh> // not <other.svh>
//       ^^^^^^^^^^ string.quoted.angle.include.sv - comment
//                  ^^^^^^^^^^^^^^^^^^ comment.line.sv - string

`define INCLUDE_FILE(F) `include F
//                      ^^^^^^^^ keyword.control.include.sv
//                               ^ variable.other.sv

`define INCLUDE_NAMED `include `FILE_NAME
//                    ^^^^^^^^ keyword.control.include.sv
//                             ^^^^^^^^^^ entity.name.function.preprocessor.sv

module m;
//<------ storage.type.module.sv
endmodule
