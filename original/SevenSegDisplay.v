// Extracted verbatim-ish from EECE 251 Labs PDF export (submitted version, known bugs preserved)
module SevenSegDisplay(
  input [3:0] bit,
  output [6:0] seg
  );

mux #(10,1) CA (
     .data_out(seg[0]),
     .select_in( {bit[3], bit[2], bit[1], bit[0]} ),
     .data_in( {1'b0, 1'b0, 1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b1,1'b0} )
);

mux #(10,1) CB (
     .data_out(seg[1]),
     .select_in( {bit[3], bit[2], bit[1], bit[0]} ),
     .data_in( {1'b0, 1'b0, 1'b0,1'b1,1'b1,1'b0,1'b0,1'b0,1'b0,1'b0} )
);

mux #(10,1) CC (
     .data_out(seg[2]),
     .select_in( {bit[3], bit[2], bit[1], bit[0]} ),
     .data_in( {1'b0, 1'b0, 1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0} )
);

mux #(10,1) CD (
     .data_out(seg[3]),
     .select_in( {bit[3], bit[2], bit[1], bit[0]} ),
     .data_in( {1'b0, 1'b0, 1'b1,1'b0,1'b0,1'b1,1'b0,1'b0,1'b1,1'b0} )
);

mux #(10,1) CE (
     .data_out(seg[4]),
     .select_in( {bit[3], bit[2], bit[1], bit[0]} ),
     .data_in( {1'b1, 1'b0, 1'b1,1'b0,1'b1,1'b1,1'b1,1'b0,1'b1,1'b0} )
);

mux #(10,1) CF (
     .data_out(seg[5]),
     .select_in( {bit[3], bit[2], bit[1], bit[0]} ),
     .data_in( {1'b0, 1'b0, 1'b1,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b0} )
);

mux #(10,1) CG (
     .data_out(seg[6]),
     .select_in( {bit[3], bit[2], bit[1], bit[0]} ),
    .data_in( {1'b0, 1'b0, 1'b1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1} )
);

endmodule
