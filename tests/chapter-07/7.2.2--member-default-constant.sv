// SYNTAX TEST "source-text.sv"

// The default value of a structure member shall be a constant expression
// (7.2.2), so a name in it reads as a constant.

  typedef struct {
    int addr = w + 1, crc = 2;
//             ^ variable.other.constant.sv
//                 ^ meta.constant-expression.sv
//                    ^^^ variable.other.sv - meta.constant-expression.sv
//                          ^ meta.constant-expression.sv
//                           ^ punctuation.terminator.semicolon.sv - meta.constant-expression.sv
    int data;
  } packet_t;
