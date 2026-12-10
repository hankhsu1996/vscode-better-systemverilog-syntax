// SYNTAX TEST "source-text.sv"

// A part of a property, a sequence, a randsequence or a pattern left
// unfinished ends at the keyword or the bracket that closes the block around
// it.

module assertions;
  property stable(x, y = 1
  endproperty
//^^^^^^^^^^^ storage.type.property.sv
  sequence rise(x, y = 1
  endsequence
//^^^^^^^^^^^ storage.type.sequence.sv
  property choose(sel);
    case (sel)
      0: a |-> b
    endcase
//  ^^^^^^^ keyword.control.endcase.sv
  endproperty
//^^^^^^^^^^^ storage.type.property.sv
endmodule
//<--------- storage.type.module.sv
module sequences;
  initial randsequence (main)
    main : first second
  endsequence
//^^^^^^^^^^^ keyword.control.endsequence.sv
  initial randsequence (main)
    first := 2
  endsequence
//^^^^^^^^^^^ keyword.control.endsequence.sv
  initial randsequence (main)
    main : case (s)
      0 : first
    endcase
//  ^^^^^^^ keyword.control.endcase.sv
  endsequence
//^^^^^^^^^^^ keyword.control.endsequence.sv
endmodule
//<--------- storage.type.module.sv
module patterns;
  initial if (v matches tagged Valid .n
  initial x = '{a: 1, b: 2
endmodule
//<--------- storage.type.module.sv
module after_patterns;
//<------ storage.type.module.sv
endmodule
