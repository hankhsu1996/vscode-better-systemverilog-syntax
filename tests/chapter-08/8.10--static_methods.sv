// SYNTAX TEST "source-text.sv"

module ticket_desk;
  class Ticket;
    static int issued = 1000;
    static function int take();
//  ^^^^^^ storage.modifier.static.sv
//         ^^^^^^^^ storage.type.function.sv
      take = issued;
      ++issued;
    endfunction
//  ^^^^^^^^^^^ storage.type.function.sv
  endclass

  Ticket window_a;
  Ticket window_b;

  initial begin
    window_b = new;
    $display("window b gets %0d", window_b.take());
    window_a = new;
    $display("window a gets %0d", window_a.take());
  end
endmodule
