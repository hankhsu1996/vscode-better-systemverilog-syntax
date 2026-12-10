// SYNTAX TEST "source-text.sv"

// The header of a class left without its semicolon, in the middle of the base
// class, the arguments of its constructor or the interfaces the class
// implements, ends at the end of the class.

class reader extends source(depth,
endclass
//<-------- storage.type.class.sv
class writer extends sink
endclass
//<-------- storage.type.class.sv
class driver implements channel
endclass
//<-------- storage.type.class.sv
interface class channel extends port
endclass
//<-------- storage.type.class.sv
module top;
//<------ storage.type.module.sv
endmodule
