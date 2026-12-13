// SYNTAX TEST "source-text.sv"

// The six stability window checks on the write port of a memory, with a
// notifier on two of them.

module sram_port (input wclk, input clr, input [3:0] addr, input wen);
  reg viol;

  specify
    specparam su_win = 3, hd_win = 1, rec_win = 4, rem_win = 2;
    $recrem( negedge clr, posedge wclk, rec_win, rem_win, viol );
//  ^^^^^^^ keyword.other.recrem.sv
//           ^^^^^^^ keyword.other.negedge.sv
//                   ^^^ variable.other.sv
//                        ^^^^^^^ keyword.other.posedge.sv
//                                ^^^^ variable.other.sv
//                                      ^^^^^^^ variable.other.sv
//                                               ^^^^^^^ variable.other.sv
//                                                        ^^^^ variable.other.sv
    $setuphold( posedge wclk, addr, su_win, hd_win );
//  ^^^^^^^^^^ keyword.other.setuphold.sv
//              ^^^^^^^ keyword.other.posedge.sv
//                      ^^^^ variable.other.sv
//                            ^^^^ variable.other.sv
//                                  ^^^^^^ variable.other.sv
//                                          ^^^^^^ variable.other.sv
    $removal( negedge clr, posedge wclk, rem_win );
//  ^^^^^^^^ keyword.other.removal.sv
//            ^^^^^^^ keyword.other.negedge.sv
//                    ^^^ variable.other.sv
//                         ^^^^^^^ keyword.other.posedge.sv
//                                 ^^^^ variable.other.sv
//                                       ^^^^^^^ variable.other.sv
    $setup( wen, posedge wclk, su_win );
//  ^^^^^^ keyword.other.setup.sv
//          ^^^ variable.other.sv
//               ^^^^^^^ keyword.other.posedge.sv
//                       ^^^^ variable.other.sv
//                             ^^^^^^ variable.other.sv
    $recovery( negedge clr, posedge wclk, rec_win );
//  ^^^^^^^^^ keyword.other.recovery.sv
//             ^^^^^^^ keyword.other.negedge.sv
//                     ^^^ variable.other.sv
//                          ^^^^^^^ keyword.other.posedge.sv
//                                  ^^^^ variable.other.sv
//                                        ^^^^^^^ variable.other.sv
    $hold( posedge wclk, wen, hd_win, viol );
//  ^^^^^ keyword.other.hold.sv
//         ^^^^^^^ keyword.other.posedge.sv
//                 ^^^^ variable.other.sv
//                       ^^^ variable.other.sv
//                            ^^^^^^ variable.other.sv
//                                    ^^^^ variable.other.sv
  endspecify
endmodule
