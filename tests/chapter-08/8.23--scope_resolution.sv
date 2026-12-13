// SYNTAX TEST "source-text.sv"

module serial_numbers;
  class Serial;
    static bit [15:0] last = 16'h0100;
//  ^^^^^^ storage.modifier.static.sv
    static function bit [15:0] mint(int step);
//  ^^^^^^ storage.modifier.static.sv
      repeat (step) ++last;
      mint = last;
    endfunction
  endclass

  initial begin
    bit [15:0] first_sn;
    first_sn = Serial::mint(4);
    $display("%h then %h", first_sn, Serial::mint(1));
//                                   ^^^^^^ entity.name.namespace.sv
//                                         ^^ punctuation.separator.scope-resolution.sv
//                                           ^^^^ entity.name.function.sv
  end
endmodule
