// SYNTAX TEST "source-text.sv"

// A case or an if at the level of module items, left unfinished, ends at the
// keyword that closes the module

module unfinished_case_item;
  case (W)
    0: sub u0 (.a(d)
endmodule
//<--------- storage.type.module.sv
module unfinished_case_header;
  case (W
endmodule
//<--------- storage.type.module.sv
module unfinished_if;
  if (P
endmodule
//<--------- storage.type.module.sv
module after;
//<------ storage.type.module.sv
endmodule
