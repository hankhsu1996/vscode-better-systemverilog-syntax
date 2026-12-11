// SYNTAX TEST "source-text.sv"

// A class property declared with two or more unpacked dimensions (e.g. an
// associative array of queues) must highlight the property name as a variable,
// not a type (IEEE 1800 8.5).

class c;
  t_e_t gvar[int][$];
//      ^^^^ variable.other.sv
  local t_e_t hvar[int][int][$];
//            ^^^^ variable.other.sv
  t_e_t svar[$];
//      ^^^^ variable.other.sv
endclass

// An extern constructor prototype names `new` (LRM 8.24, A.1.9
// class_constructor_prototype)
class with_extern_new;
  extern function new(int a);
//^^^^^^ storage.modifier.extern.sv
//       ^^^^^^^^ storage.type.function.sv
//                ^^^ entity.name.function.sv
//                    ^^^ entity.name.type.sv
//                        ^ variable.other.sv
//                         ^ punctuation.section.group.end.sv
//                          ^ punctuation.terminator.semicolon.sv
  extern function void f();
//                     ^ entity.name.function.sv
  int x;
//    ^ meta.class-body.sv variable.other.sv
endclass
//<-------- storage.type.class.sv

// A name whose parameter values are followed by "::" is a class scope (8.25.1,
// A.8.4), wherever it stands
module parameterized_class_scopes;
  c #(8)::t v;
//      ^^ punctuation.separator.scope-resolution.sv
//        ^ entity.name.type.sv
//          ^ variable.other.sv
  initial c #(8)::f(a);
//              ^^ punctuation.separator.scope-resolution.sv
//                ^ entity.name.function.sv
  initial begin
    c #(8)::f(a);
//        ^^ punctuation.separator.scope-resolution.sv
//          ^ entity.name.function.sv
    c #(8)::t w;
//          ^ entity.name.type.sv
//            ^ variable.other.sv
    uvm_config_db#(virtual bus_if)::set(null, "*", "vif", vif);
//                                ^^ punctuation.separator.scope-resolution.sv
//                                  ^^^ entity.name.function.sv
    a #(1)::b #(2)::f(1);
//                  ^ entity.name.function.sv
    c #(d #(1))::f(a);
//               ^ entity.name.function.sv
    x = c #(8)::K;
//            ^^ punctuation.separator.scope-resolution.sv
    c #(.S(")"))::f(a);
//                ^ entity.name.function.sv
    x = c #(.S(")"))::K;
//      ^ meta.class-scope.sv
//        ^ - meta.delay-control.sv
  end
  if (P) begin
    c #(8)::t u;
//            ^ variable.other.sv
  end
  case (P)
    0: c #(8)::t u;
//               ^ variable.other.sv
  endcase
endmodule

class parameterized_class_scope_in_class;
  c #(8)::t p;
//          ^ variable.other.sv
  c #(2) h; c #(1)::t q;
//       ^ variable.other.sv
//                    ^ variable.other.sv
  function void g();
    c #(8)::f(a);
//          ^ entity.name.function.sv
  endfunction
endclass

class extends_a_nested_class extends c #(8)::inner #(2);
//                                         ^^ punctuation.separator.scope-resolution.sv
//                                           ^^^^^ entity.name.type.sv
endclass

package parameterized_class_scope_in_package;
  c #(8)::t p;
//          ^ variable.other.sv
endpackage

// A name whose parameter values are followed by a name is an instance, also
// where a class scope follows on the same line or the values span lines
module instances_beside_class_scopes;
  sub #(.N(2)) u1 (.a(d)); initial c #(1)::f(a);
//             ^^ variable.other.sv
//                                         ^ entity.name.function.sv
  sub #(
    .N(2)
  ) u2 (.a(d));
//  ^^ variable.other.sv
endmodule
