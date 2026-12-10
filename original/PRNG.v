// Extracted verbatim-ish from EECE 251 Labs PDF export (submitted version, known bugs preserved)
module PRNG(
   input clk,
       input startButton,
       input resetButton,
       output [3:0] bit
);

wire [3:0] lfsr;
wire [3:0] d;
wire feedback;


xor (feedback, lfsr[3], lfsr[2]);

dff d0(
       .data_out(lfsr[0]),
       .in_D(feedback),
       .in_CLK( clk)
);

dff d1(
       .data_out(lfsr[1]),
       .in_D( d[1]),
       .in_CLK( clk)
);

dff d2(
       .data_out(lfsr[2]),
       .in_D( d[2] ),
       .in_CLK( clk)
);

dff d3(
       .data_out(lfsr[3]),
       .in_D( d[3]),
       .in_CLK( clk)
);

// Hold Number

wire [3:0] hold;
wire twoFour;
wire moreThanNine;
wire allow;
wire enableHold;

or (twoFour, lfsr[2], lfsr[1]);
and (moreThanNine, lfsr[3], twoFour);
not (allow, moreThanNine);
and (enableHold, allow, startButton);

mux #(2,1) Bit0 (
     .data_out(hold[0]),
     .select_in( {enableHold} ),
     .data_in( {lfsr[0], bit[0]} )
);

mux #(2,1) Bit1 (
     .data_out(hold[1]),
     .select_in( {enableHold} ),
     .data_in( {lfsr[1], bit[1]} )
);

mux #(2,1) Bit2 (
     .data_out(hold[2]),
     .select_in( {enableHold} ),
     .data_in( {lfsr[2], bit[2]} )
);

mux #(2,1) Bit3 (
     .data_out(hold[3]),
     .select_in( {enableHold} ),
     .data_in( {lfsr[3], bit[3]} )
);

dff hold0(
       .data_out(bit[0]),
       .in_D(hold[0]),
       .in_CLK( clk)
);

dff hold1(
       .data_out(bit[1]),
       .in_D( hold[1]),
       .in_CLK( clk)
);

dff hold2(
       .data_out(bit[2]),
       .in_D( hold[2] ),
       .in_CLK( clk)
);

dff hold3(
       .data_out(bit[3]),
       .in_D( hold[3]),
       .in_CLK( clk)
);

endmodule
