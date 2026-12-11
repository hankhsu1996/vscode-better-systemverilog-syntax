// SYNTAX TEST "source-text.sv"

// The label or the statement of a case item left unfinished ends where the
// case ends.

module unfinished_case_item;
  initial begin
    case (x)
      0: a =
    endcase
//  ^^^^^^^ keyword.control.endcase.sv - meta.assignments.sv
    case (x) matches
      tagged Valid .
    endcase
//  ^^^^^^^ keyword.control.endcase.sv
    case (x)
      0, 1
    endcase
//  ^^^^^^^ keyword.control.endcase.sv
    randcase
      1: if (c)
    endcase
//  ^^^^^^^ keyword.control.endcase.sv
  end
  initial x = 1;
//^^^^^^^ keyword.control.initial.sv - meta.seq-block.sv
endmodule
