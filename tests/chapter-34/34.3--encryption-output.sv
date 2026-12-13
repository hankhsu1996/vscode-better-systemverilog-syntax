// SYNTAX TEST "source-text.sv"

// A decryption envelope with a key_block and a data_block, both base64 encoded
module filter_core (input logic clk, input logic [7:0] din, output logic [7:0] dout);
`pragma protect begin_protected
//<------- keyword.control.pragma.sv
`pragma protect version=1
`pragma protect author="Example Filters", author_info="leaky integrator"
`pragma protect key_keyowner="Sim Vendor", key_keyname="sim-key-1", key_method="rsa"
`pragma protect encoding=(enctype="base64", line_length=64, bytes=61), key_block
//<------- keyword.control.pragma.sv
c2Vzc2lvbiBrZXkgZm9yIGZpbHRlcl9jb3JlLCB3cmFwcGVkIGZvciB0aGUgc2lt
//<---------------------------------------------------------------- meta.encoded-block.sv string.unquoted.encoded.sv
dWxhdG9yIHZlbmRvcg==
//<-------------------- string.unquoted.encoded.sv
`pragma protect data_method="aes128-cbc"
//<------- keyword.control.pragma.sv - meta.encoded-block.sv
`pragma protect encoding=(enctype="uuencode", bytes=115), data_block
//<------- keyword.control.pragma.sv
M("!L;V=I8R!;.3HP72!A8V,["B`@86QW87ES7V9F($`H<&]S961G92!C;&LI
//<------------------------------------------------------------- meta.encoded-block.sv string.unquoted.encoded.sv
M(&)E9VEN"B`@("!A8V,@/#T@86-C("T@*&%C8R`^/B`R*2`K(&1I;CL*("`@
//<------------------------------------------------------------- string.unquoted.encoded.sv
9(&1O=70@/#T@86-C6SDZ,ET["B`@96YD"@``
//<------------------------------------- string.unquoted.encoded.sv
`
//<- string.unquoted.encoded.sv
`pragma protect end_protected
//<------- keyword.control.pragma.sv - meta.encoded-block.sv
`pragma reset protect
//<------- keyword.control.pragma.sv

endmodule : filter_core
//<--------- storage.type.module.sv
