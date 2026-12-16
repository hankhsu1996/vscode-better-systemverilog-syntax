// SYNTAX TEST "source-text.sv"

// Tasks an interface defines, called through a generic interface port
interface cmd_if (input logic clk);
  logic [7:0] opcode;
  logic busy;

  task issue(input logic [7:0] op); // sends one command
//^^^^ storage.type.task.sv
//     ^^^^^ entity.name.function.sv
    opcode = op;
    busy = 1;
  endtask : issue
//^^^^^^^ storage.type.task.sv
//          ^^^^^ entity.name.function.sv

  task drain;
    busy = 0;
  endtask : drain
endinterface : cmd_if

module controller (interface c);
  initial begin
    c.issue(8'h1F);
//    ^^^^^ entity.name.function.sv
    @(posedge c.clk) c.drain;
  end
endmodule

module cmd_top;
  logic clk;
  cmd_if ch (clk);
  controller ctl (ch);
endmodule


// A modport lists the interface tasks that a module connected to it may call
interface reg_if (input logic clk);
  logic [15:0] addr, data;
  logic we;

  task write_reg(input logic [15:0] a, d);
  endtask

  task read_reg(input logic [15:0] a);
  endtask

  task reset_all;
  endtask

  task snapshot;
  endtask

  modport cpu (input clk, output addr, we, ref data,
    import write_reg, read_reg);
//  ^^^^^^ keyword.control.import.sv
//         ^^^^^^^^^ entity.name.function.sv
//                    ^^^^^^^^ entity.name.function.sv
  modport debugger (input clk, addr, data, import reset_all, snapshot);
endinterface : reg_if

module cpu_core (interface bus);
  always @(posedge bus.clk)
    if (bus.we)
      bus.write_reg(bus.addr, 16'h00FF);
//        ^^^^^^^^^ entity.name.function.sv
    else
      bus.read_reg(bus.addr);
endmodule

module jtag (interface j);
  initial j.snapshot();
endmodule : jtag

module reg_top;
  logic clk = 0;
  reg_if r (clk);
  jtag full (r); // no modport, so every task is visible
  cpu_core core (r.cpu);
  jtag dbg (r.debugger);
endmodule


// A task that a modport exports is defined in the module connected to it
interface irq_if (input logic clk);
  logic [3:0] line;
  modport raiser (output line, input clk,
    import task Service(input logic [3:0] which),
//  ^^^^^^ keyword.control.import.sv
//         ^^^^ storage.type.task.sv
//         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.task-prototype.sv
//              ^^^^^^^ entity.name.function.sv
//                      ^^^^^ storage.modifier.input.sv
//                            ^^^^^ storage.type.built-in.sv
//                                  ^^^^^ meta.dimension.sv
    task Mask(input logic [3:0] bits));
//  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.task-prototype.sv
  modport handler (input line, clk,
    export Service,
//  ^^^^^^ keyword.control.export.sv
//         ^^^^^^^ entity.name.function.sv
      Mask);
//    ^^^^ entity.name.function.sv
endinterface : irq_if

module device (interface d);
  always @(posedge d.clk)
    if (d.line != 0) d.Service(d.line);
    else d.Mask(4'hF);
endmodule

module isr (interface h);
  int served;

  task h.Service; // called by the device through the interface
//     ^ variable.other.sv
//       ^^^^^^^ entity.name.function.sv
    served++;
  endtask

  task h.Mask;
  endtask
endmodule

module irq_top;
  logic clk;
  irq_if bus (clk);
  isr h0 (bus.handler);
  device dev (bus.raiser);
endmodule


// Several modules export one task, and a call runs it in each of them at once
interface lane_if (input logic clk);
  logic [31:0] word;
  int ready_count;

  // every lane runs these together, as the branches of a fork-join
  extern forkjoin task countReady();
//^^^^^^ storage.modifier.extern.sv
//       ^^^^^^^^ storage.modifier.forkjoin.sv
//                ^^^^ storage.type.task.sv
//                     ^^^^^^^^^^ entity.name.function.sv
  extern forkjoin task Fetch (input int slot);
  extern forkjoin task Flush (input int slot);

  modport sched (input clk, ref word,
    import task Fetch(input int slot),
    task Flush(input int slot));

  modport lane (input clk, ref word, ready_count,
    export countReady, Fetch, Flush);

  initial begin
    #1 countReady;
    if (ready_count < 2) $warning("only %0d lanes", ready_count);
  end
endinterface : lane_if

module lane_unit #(parameter int Id = 0, Depth = 4) (interface l);
  logic [31:0] slots [Depth];
  bit pending;

  task l.countReady();
    l.ready_count += 1;
  endtask

  task l.Flush(input int slot); // clears one slot
    if (slot / Depth == Id) slots[slot % Depth] = '0;
  endtask

  task l.Fetch(input int slot); // reads one slot
    if (slot / Depth == Id) begin
      pending = 1;
      #2 l.word = slots[slot % Depth];
      pending = 0;
    end
  endtask
endmodule

module scheduler (interface s);
  typedef enum {FETCH, FLUSH} kind_e;
  kind_e kind;
  int slot;

  always @(posedge s.clk) begin
    slot = $urandom_range(7);
    kind = kind_e'(slot & 1);
    if (kind == FLUSH) begin
      flush_it: s.Flush(slot);
      $display("%t flushed slot %0d", $time, slot);
    end
    else begin
      fetch_it: s.Fetch(slot);
      $display("%t slot %0d holds %h", $time, slot, s.word);
    end
  end
endmodule

module lanes_top;
  logic clk = 0;

  lane_if link (clk);
  lane_unit #(0) lane0 (link.lane);
  lane_unit #(.Id(1)) lane1 (link.lane);
  scheduler sch (link.sched);

  function void halt();
    disable link.Flush; // stops the call in every lane
    disable lane0.l.Fetch; // stops only the call in lane0
    if (lane1.pending) $display("lane1 was busy");
  endfunction

  always #5 clk = !clk;
  initial begin
    #40 halt();
    #100 $finish;
  end
endmodule

// Misc: extern function
interface Test;
  extern function void foo();
//^^^^^^ storage.modifier.extern.sv
//       ^^^^^^^^ storage.type.function.sv
//                ^^^^ storage.type.built-in.sv
//                     ^^^ entity.name.function.sv

  extern function my_type foo();
//^^^^^^ storage.modifier.extern.sv
//       ^^^^^^^^ storage.type.function.sv
//                ^^^^^^^ entity.name.type.sv
//                        ^^^ entity.name.function.sv

  extern task foo();
//^^^^^^ storage.modifier.extern.sv
//       ^^^^ storage.type.task.sv
//            ^^^ entity.name.function.sv
endinterface
