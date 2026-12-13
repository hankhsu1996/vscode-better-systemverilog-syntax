// SYNTAX TEST "source-text.sv"

// 26.6: a package passes on names it has imported
package link_cfg;
  parameter int LANES = 4;
  parameter int RATE = 8;
endpackage

package phy_cfg;
  parameter int TAPS = 3;
  function int taps_for(int lanes);
    return lanes + TAPS;
  endfunction
endpackage

// Exports every name it imports, also those imported after the export
package board_cfg;
  export * ::*;
//^^^^^^ keyword.control.export.sv
//       ^ keyword.operator.wildcard.sv
//         ^^ punctuation.separator.scope-resolution.sv
//           ^ keyword.operator.wildcard.sv
//            ^ punctuation.terminator.semicolon.sv
  import phy_cfg::taps_for;
//^^^^^^ keyword.control.import.sv
//       ^^^^^^^ entity.name.namespace.sv
//              ^^ punctuation.separator.scope-resolution.sv
//                ^^^^^^^^ entity.name.function.sv
  import link_cfg::*;
//                 ^ keyword.operator.wildcard.sv
  parameter int WIDTH = LANES * RATE;
endpackage

package serdes_cfg;
  import board_cfg::LANES; import link_cfg::LANES;
  // Both name the declaration in link_cfg, so both exports are legal
  export link_cfg::LANES; export board_cfg::LANES;
//^^^^^^ keyword.control.export.sv
//       ^^^^^^^^ entity.name.namespace.sv
//               ^^ punctuation.separator.scope-resolution.sv
//                      ^ punctuation.terminator.semicolon.sv
//                        ^^^^^^ keyword.control.export.sv
//                               ^^^^^^^^^ entity.name.namespace.sv
endpackage

package clash_cfg;
  import phy_cfg::*;
  export phy_cfg::TAPS;
  // Error: the export already refers to TAPS, so it cannot be declared here
  localparam int TAPS = 5;
//^^^^^^^^^^ storage.modifier.localparam.sv
endpackage

module lane_ctrl;
  import serdes_cfg::*;
  import board_cfg::WIDTH;
  logic [WIDTH-1:0] data [LANES];
//       ^^^^^ variable.other.constant.sv
endmodule
//<--------- storage.type.module.sv
