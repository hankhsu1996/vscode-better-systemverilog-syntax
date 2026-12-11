// SYNTAX TEST "source-text.sv"

// new takes arguments in a group, or the size of a dynamic array in brackets
// and the array to copy in a group, or the object a copy is made of, and
// each may stand on a later line (8.7, 8.12, 7.5.1, A.2.4). The syntax puts
// new only on the right of an assignment or an initializer (A.2.4, A.6.2), and
// new written anywhere else in an expression reads the same.

class d extends c;
  function new(int x);
    super.new(x);
//        ^^^ entity.name.function.sv
  endfunction
endclass

module m;
  initial begin
    obj = new(3);
//        ^^^ meta.class-new.sv entity.name.function.sv
//           ^ meta.class-new.sv punctuation.section.group.begin.sv
    obj = new
      (4);
//    ^ meta.class-new.sv punctuation.section.group.begin.sv
//       ^ punctuation.terminator.semicolon.sv - meta.class-new.sv
    arr = new[4](old);
//           ^ meta.class-new.sv meta.dimension.sv
//              ^ meta.class-new.sv punctuation.section.group.begin.sv
    copy = new obj;
//         ^^^ meta.class-new.sv entity.name.function.sv
//             ^^^ variable.other.sv
    h = pkg::c::new(5);
//              ^^^ meta.class-new.sv entity.name.function.sv
    q.push_back(new(6));
//              ^^^ meta.class-new.sv entity.name.function.sv
//                     ^ punctuation.terminator.semicolon.sv - meta.class-new.sv
  end
endmodule

class e;
  function e make();
    return new(7);
//         ^^^ meta.class-new.sv entity.name.function.sv
  endfunction
endclass
