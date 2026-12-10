// Extracted verbatim-ish from EECE 251 Labs PDF export (submitted version, known bugs preserved)
module numberDisplay(
  input clk,
  input startButton,
  input resetButton,
  input gamenotStarted,
  input [6:0] number0,
  input [6:0] number1,
  input [6:0] number2,
  input [6:0] number3,
  input [3:0] correctDisplay,
  output [6:0] seg,
  output [3:0] an
  );

  wire [1:0] q;
  wire [1:0] d;
  wire andq;
  wire [6:0] gameSeg;
  wire [3:0]ancycle;

   dff d0(
       .data_out(q[0]),
       .in_D(d[0]),
       .in_CLK( clk )
       );

       dff d1(
       .data_out(q[1]),
       .in_D(d[1]),
       .in_CLK( clk )
       );
       //0
       not (d[0], q[0]);
       //1
       and (andq, q[0], 1'b1);
       xor (d[1], q[1], andq);

// anodes
mux #(4,1) anode0 (
       .data_out(ancycle[0]),
       .select_in( {q[1],q[0]} ),
     .data_in( {1'b1,1'b1,1'b1,1'b0} )
);

mux #(4,1) anode1 (
     .data_out(ancycle[1]),
     .select_in( {q[1],q[0]} ),
     .data_in( {1'b1,1'b1,1'b0,1'b1} )
);

mux #(4,1) anode2 (
     .data_out(ancycle[2]),
     .select_in( {q[1],q[0]} ),
     .data_in( {1'b1,1'b0,1'b1,1'b1} )
);
mux #(4,1) anode3 (
     .data_out(ancycle[3]),
     .select_in( {q[1],q[0]} ),
     .data_in( {1'b0,1'b1,1'b1,1'b1} )
);

wire [3:0] notcorrectDisplay;
not(notcorrectDisplay[0], correctDisplay[0]);
not(notcorrectDisplay[1], correctDisplay[1]);
not(notcorrectDisplay[2], correctDisplay[2]);
not(notcorrectDisplay[3], correctDisplay[3]);

or(an[0], ancycle[0], notcorrectDisplay[0]);
or(an[1], ancycle[1], notcorrectDisplay[1]);
or(an[2], ancycle[2], notcorrectDisplay[2]);
or(an[3], ancycle[3], notcorrectDisplay[3]);

//segs
mux #(4,1) gameSeg0 (
      .data_out(gameSeg[0]),
      .select_in( {q[1],q[0]} ),
      .data_in( {number3[0],number2[0],number1[0],number0[0]} )
);

mux #(4,1) gameSeg1 (
     .data_out(gameSeg[1]),
     .select_in( {q[1],q[0]} ),
     .data_in( {number3[1],number2[1],number1[1],number0[1]} )
);
mux #(4,1) gameSeg2 (
     .data_out(gameSeg[2]),
     .select_in( {q[1],q[0]} ),
     .data_in( {number3[2],number2[2],number1[2],number0[2]} )
);

mux #(4,1) gameSeg3 (
     .data_out(gameSeg[3]),
     .select_in( {q[1],q[0]} ),
     .data_in( {number3[3],number2[3],number1[3],number0[3]} )
);

mux #(4,1) gameSeg4 (
     .data_out(gameSeg[4]),
     .select_in( {q[1],q[0]} ),
     .data_in( {number3[4],number2[4],number1[4],number0[4]} )
);

mux #(4,1) gameSeg5 (
     .data_out(gameSeg[5]),
     .select_in( {q[1],q[0]} ),
     .data_in( {number3[5],number2[5],number1[5],number0[5]} )
);

mux #(4,1) gameSeg6 (
     .data_out(gameSeg[6]),
     .select_in( {q[1],q[0]} ),
     .data_in( {number3[6],number2[6],number1[6],number0[6]} )
);

wire [6:0] bombB = 7'b0000011;
wire [6:0] bombO = 7'b1000000;
wire [6:0] bombM = 7'b1101010;
wire [6:0] bombSeg;
wire displayBomb;
or(displayBomb, resetButton, gamenotStarted);

mux #(4,1) bomb0 (
     .data_out(bombSeg[0]),
     .select_in( {q[1],q[0]} ),
     .data_in( {bombB[0], bombO[0],bombM[0],bombB[0]} )
);

mux #(4,1) bomb1 (
      .data_out(bombSeg[1]),
      .select_in( {q[1],q[0]} ),
      .data_in( {bombB[1],bombO[1],bombM[1],bombB[1]} )
);

mux #(4,1) bomb2 (
     .data_out(bombSeg[2]),
     .select_in( {q[1],q[0]} ),
     .data_in( {bombB[2],bombO[2],bombM[2],bombB[2]} )
);

mux #(4,1) bomb3 (
     .data_out(bombSeg[3]),
     .select_in( {q[1],q[0]} ),
     .data_in( {bombB[3],bombO[3],bombM[3],bombB[3]} )
);

mux #(4,1) bomb4 (
     .data_out(bombSeg[4]),
     .select_in( {q[1],q[0]} ),
     .data_in( {bombB[4],bombO[4],bombM[4],bombB[4]} )
);

mux #(4,1) bomb5 (
     .data_out(bombSeg[5]),
     .select_in( {q[1],q[0]} ),
     .data_in( {bombB[5],bombO[5],bombM[5],bombB[5]} )
);

mux #(4,1) bomb6 (
     .data_out(bombSeg[6]),
     .select_in( {q[1],q[0]} ),
     .data_in( {bombB[6],bombO[6],bombM[6],bombB[6]} )
);

mux #(2,1) seg0 (
   .data_out(seg[0]),
   .select_in({displayBomb}),
   .data_in({bombSeg[0], gameSeg[0]})
);

mux #(2,1) seg1 (
  .data_out(seg[1]),
  .select_in({displayBomb}),
     .data_in({bombSeg[1], gameSeg[1]})
);

mux #(2,1) seg2 (
   .data_out(seg[2]),
   .select_in({displayBomb}),
   .data_in({bombSeg[2], gameSeg[2]})
);

mux #(2,1) seg3 (
   .data_out(seg[3]),
   .select_in({displayBomb}),
   .data_in({bombSeg[3], gameSeg[3]})
);

mux #(2,1) seg4 (
   .data_out(seg[4]),
   .select_in({displayBomb}),
   .data_in({bombSeg[4], gameSeg[4]})
);

mux #(2,1) seg5 (
   .data_out(seg[5]),
   .select_in({displayBomb}),
   .data_in({bombSeg[5], gameSeg[5]})
);

mux #(2,1) seg6 (
   .data_out(seg[6]),
   .select_in({displayBomb}),
   .data_in({bombSeg[6], gameSeg[6]})
);
endmodule
