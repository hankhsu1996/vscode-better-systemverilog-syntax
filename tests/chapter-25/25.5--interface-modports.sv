// SYNTAX TEST "source-text.sv"

// Two modports in one declaration, each chosen in a module header
interface hs_wires;
  wire vld, dat, rdy, err;
  modport src (output vld, dat, input rdy, err),
//^^^^^^^ storage.type.modport.sv
//        ^^^ entity.name.type.sv
//            ^ punctuation.section.group.begin.sv
//             ^^^^^^ storage.modifier.output.sv
//                    ^^^ variable.other.sv
//                       ^ punctuation.separator.comma.sv
//                         ^^^ variable.other.sv
//                            ^ punctuation.separator.comma.sv
//                              ^^^^^ storage.modifier.input.sv
//                                    ^^^ variable.other.sv
//                                       ^ punctuation.separator.comma.sv
//                                         ^^^ variable.other.sv
//                                            ^ punctuation.section.group.end.sv
          dst (input vld, dat, output rdy, err);
//        ^^^ entity.name.type.sv
endinterface

module sink_end (hs_wires.dst rx);
endmodule

module source_end (hs_wires.src tx);
//                 ^^^^^^^^ entity.name.type.interface.sv
//                          ^^^ entity.name.type.sv
//                              ^^ variable.other.sv
endmodule

module hs_pair;
  hs_wires w ();
  sink_end u_sink (.rx(w));
  source_end u_src (.tx(w));
endmodule


// One interface, with its modport chosen in the module header, at the
// instance, or not at all
interface fifo_if (input logic ck);
  logic push, pop, full, empty;
  logic [7:0] wdata, rdata;
  logic [3:0] level;

  modport producer (
    input full, level, ck,
    output push, wdata,
    ref rdata
  );

  modport consumer(input empty, rdata, ck,
    output pop,
    ref level);
endinterface : fifo_if

module writer (fifo_if.producer w); // chosen in the header
  logic [7:0] next;
  always @(posedge w.ck)
    w.push <= !w.full && next != 0;
endmodule

module reader (fifo_if r); // chosen at the instance
  always @(posedge r.ck) r.pop <= !r.empty;
endmodule

module monitor (interface m); // any interface, with any modport
//              ^^^^^^^^^ storage.type.interface.sv
//                        ^ variable.other.sv
endmodule

module fifo_top;
  logic ck = 1;
  fifo_if q0 (ck), q1 (ck);
  initial repeat (12) #3 ck = ~ck;
  writer wr (.w(q0));
  reader rd (q0.consumer);
//              ^^^^^^^^ variable.other.sv
  monitor mon (q1.producer);
endmodule


// A modport port can name an expression of the interface's signals
interface cfg_if;
  logic [31:0] regs;
  int ones_lo, ones_hi;
  bit valid;
  modport low (output .Ones(ones_lo), input .Data(regs[15:0]), valid);
//                    ^ punctuation.definition.named-port-connection.sv
//                     ^^^^ variable.other.sv
//                          ^^^^^^^ variable.other.sv
//                                          ^ punctuation.definition.named-port-connection.sv
//                                           ^^^^ variable.other.sv
//                                                ^^^^ variable.other.sv
//                                                    ^^^^^^ meta.dimension.sv
//                                                             ^^^^^ variable.other.sv
  modport high (output .Ones(ones_hi), input .Data(regs[31:16]), valid);
endinterface

module popcount (interface p);
  always_comb p.Ones = p.valid ? $countones(p.Data) : 0;
endmodule

module counter_top;
  cfg_if c ();
  popcount pc_lo (c.low);
  popcount pc_hi (c.high);
  initial begin
    c.valid = 1;
    c.regs = 32'h0003_00FF;
    #1 $display("%0d %0d", c.ones_lo, c.ones_hi); // prints 8 2
  end
endmodule


// A modport can name a clocking block
interface spi_if (input logic sclk);
  wire cs_n, mosi, miso;
  wire [3:0] dq;

  modport device (input sclk, cs_n, mosi,
    output miso,
    inout dq);

  clocking drv_cb @(negedge sclk);
//^^^^^^^^ storage.type.clocking.sv
//         ^^^^^^ variable.other.sv
    output cs_n, mosi;
    input miso;
    inout dq;
    property frame; $fell(cs_n) |-> ##8 $rose(cs_n); endproperty
  endclocking

  modport tb_direct (output cs_n, mosi, input miso, inout dq);
  modport tb_clocked (clocking drv_cb);
//                    ^^^^^^^^ keyword.other.clocking.sv
//                             ^^^^^^ variable.other.sv
endinterface
