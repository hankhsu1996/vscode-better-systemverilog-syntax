// SYNTAX TEST "source-text.sv"

module associative_other_types();

typedef struct {
  logic [7:0] attrs [*];
//                   ^ keyword.operator.wildcard.sv
  shortint row;
} CellKey;


// The grammar does not provide a way to distinguish between a parameter and a class type, so semantic analysis is needed.

real weight [ CellKey ];
//            ^^^^^^^ variable.other.constant.sv

endmodule
