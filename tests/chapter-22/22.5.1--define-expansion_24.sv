// SYNTAX TEST "source-text.sv"

// No macro or argument is substituted inside an ordinary string literal
module scoreboard;
  `define TOTAL 12
  `define SUMMARY(n) "n of `TOTAL passed"
//                    ^ string.quoted.double.sv
//                         ^^^^^^ string.quoted.double.sv
  string note = "`TOTAL tests run";
//                ^^^^^^ string.quoted.double.sv
  initial begin
    note = `SUMMARY(nine);
//         ^^^^^^^^ entity.name.function.preprocessor.sv
    $display("%0d", `TOTAL);
//                  ^^^^^^ entity.name.function.preprocessor.sv
  end
endmodule
