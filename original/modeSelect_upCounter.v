// Extracted verbatim-ish from EECE 251 Labs PDF export (submitted version, known bugs preserved)
module modeSelect(
input [27:0] q,
input mode,
output eq,
output seeNumbers
);
wire [26:0] notq;
wire mode0;
wire easyMode;
wire hardMode;

not (mode0, mode);
// not all of them
not(notq[0], q[0]);
not(notq[1], q[1]);
not(notq[2], q[2]);
not(notq[3], q[3]);
not(notq[4], q[4]);
not(notq[5], q[5]);
not(notq[6], q[6]);
not(notq[7], q[7]);
not(notq[8], q[8]);
not(notq[9], q[9]);
not(notq[10], q[10]);
not(notq[11], q[11]);
not(notq[12], q[12]);
not(notq[13], q[13]);
not(notq[14], q[14]);
not(notq[15], q[15]);
not(notq[16], q[16]);
not(notq[17], q[17]);
not(notq[18], q[18]);
not(notq[19], q[19]);
not(notq[20], q[20]);
not(notq[21], q[21]);
not(notq[22], q[22]);
not(notq[23], q[23]);
not(notq[24], q[24]);
not(notq[25], q[25]);
not(notq[26], q[26]);

// Easy Mode -> 200 000 000 = 1011111010111100001000000000
and(easyMode, mode0, q[27], notq[26], q[25], q[24], q[23], q[22], q[21], notq[20], q[19], notq[18],
q[17], q[16], q[15], q[14], notq[13], notq[12], notq[11], notq[10], q[9], notq[8], notq[7], notq[6],
notq[5], notq[4], notq[3], notq[2], notq[1], notq[0]);


// Hard Mode -> 100 000 000 = 101111101011110000100000000
and(hardMode, mode, q[26], notq[25], q[24], q[23], q[22], q[21], q[20], notq[19], q[18], notq[17],
q[16], q[15], q[14], q[13], notq[12], notq[11], notq[10], notq[9], q[8], notq[7], notq[6], notq[5],
notq[4], notq[3], notq[2], notq[1], notq[0]);


// seeNumbers -> 25 000 000 = 1011111010111100001000000
and(seeNumbers, q[24], notq[23], q[22], q[21], q[20], q[19], q[18], notq[17], q[16], notq[15],
q[14], q[13], q[12], q[11], notq[10], notq[9], notq[8], notq[7], q[6], notq[5], notq[4], notq[3], notq[2],
notq[1], notq[0]);

or(eq, easyMode, hardMode);
endmodule
module upCounter(
input clk,
input en,
output [27:0] q
);

wire [27:0] d;
wire [26:0] andy;

dff_en d0(
      .data_out(q[0]),
      .in_D(d[0]),
      .in_CLK( clk ),
      .in_EN(en)
);

dff_en d1(
      .data_out(q[1]),
      .in_D(d[1]),
      .in_CLK( clk ),
      .in_EN(en)
);

dff_en d2(
      .data_out(q[2]),
      .in_D(d[2]),
      .in_CLK( clk ),
      .in_EN(en)
);

dff_en d3(
      .data_out(q[3]),
      .in_D(d[3]),
      .in_CLK( clk ),
      .in_EN(en)
);

dff_en d4(
      .data_out(q[4]),
      .in_D(d[4]),
      .in_CLK( clk ),
      .in_EN(en)
);
dff_en d5(
      .data_out(q[5]),
      .in_D(d[5]),
      .in_CLK( clk ),
      .in_EN(en)
);

dff_en d6(
      .data_out(q[6]),
      .in_D(d[6]),
      .in_CLK( clk ),
      .in_EN(en)
);

dff_en d7(
      .data_out(q[7]),
      .in_D(d[7]),
      .in_CLK( clk ),
      .in_EN(en)
);

dff_en d8(
      .data_out(q[8]),
      .in_D(d[8]),
      .in_CLK( clk ),
      .in_EN(en)
);

dff_en d9(
      .data_out(q[9]),
      .in_D(d[9]),
      .in_CLK( clk ),
      .in_EN(en)
);

dff_en d10(
      .data_out(q[10]),
      .in_D(d[10]),
      .in_CLK( clk ),
      .in_EN(en)
);

dff_en d11(
      .data_out(q[11]),
      .in_D(d[11]),
      .in_CLK( clk ),
      .in_EN(en)
);

dff_en d12(
      .data_out(q[12]),
      .in_D(d[12]),
      .in_CLK( clk ),
      .in_EN(en)
);

dff_en d13(
      .data_out(q[13]),
      .in_D(d[13]),
      .in_CLK( clk ),
      .in_EN(en)
);

dff_en d14(
      .data_out(q[14]),
      .in_D(d[14]),
      .in_CLK( clk ),
      .in_EN(en)
);

dff_en d15(
      .data_out(q[15]),
      .in_D(d[15]),
      .in_CLK( clk ), 
.in_EN(en)
);

dff_en d16(
      .data_out(q[16]),
      .in_D(d[16]),
      .in_CLK( clk ), 
.in_EN(en)
);

dff_en d17(
      .data_out(q[17]),
      .in_D(d[17]),
      .in_CLK( clk ), 
.in_EN(en)
);

dff_en d18(
      .data_out(q[18]),
      .in_D(d[18]),
      .in_CLK( clk ), 
.in_EN(en)
);

dff_en d19(
      .data_out(q[19]),
      .in_D(d[19]),
      .in_CLK( clk ), 
.in_EN(en)
);

dff_en d20(
      .data_out(q[20]),
      .in_D(d[20]),
      .in_CLK( clk ), 
.in_EN(en)
);

dff_en d21(
      .data_out(q[21]),
      .in_D(d[21]),
      .in_CLK( clk ), 
.in_EN(en)
);

dff_en d22(
      .data_out(q[22]),
      .in_D(d[22]),
      .in_CLK( clk ), 
.in_EN(en)
);

dff_en d23(
      .data_out(q[23]),
      .in_D(d[23]),
      .in_CLK( clk ), 
.in_EN(en)
);
dff_en d24(
      .data_out(q[24]),
      .in_D(d[24]),
      .in_CLK( clk ), 
.in_EN(en)
);

dff_en d25(
      .data_out(q[25]),
      .in_D(d[25]),
      .in_CLK( clk ), 
.in_EN(en)
);

dff_en d26(
      .data_out(q[26]),
      .in_D(d[26]),
      .in_CLK( clk ), 
.in_EN(en)
);

dff_en d27(
       .data_out(q[27]),
       .in_D(d[27]),
       .in_CLK( clk ), 
.in_EN(en)
);
//0
not (d[0], q[0]);
//1
and (andy[0], q[0], 1'b1);
xor (d[1], q[1], andy[0]);

//2
and (andy[1], q[1], q[0]);
xor (d[2], q[2], andy[1]);

//3
and (andy[2], q[2], q[1], q[0]);
xor (d[3], q[3], andy[2]);

//4
and (andy[3], q[3], q[2], q[1], q[0]);
xor (d[4], q[4], andy[3]);

//5
and (andy[4], q[4], q[3], q[2], q[1], q[0]);
xor (d[5], q[5], andy[4]);

//6
and (andy[5], q[5], q[4], q[3], q[2], q[1], q[0]);
xor (d[6], q[6], andy[5]);

//7
and (andy[6], q[6], q[5], q[4], q[3], q[2], q[1], q[0]);
xor (d[7], q[7], andy[6]);

//8
and (andy[7], q[7], q[6], q[5], q[4], q[3], q[2], q[1], q[0]);
xor (d[8], q[8], andy[7]);

//9
and (andy[8], q[8], q[7], q[6], q[5], q[4], q[3], q[2], q[1], q[0]);
xor (d[9], q[9], andy[8]);

//10
and (andy[9], q[9], q[8], q[7], q[6], q[5], q[4], q[3], q[2], q[1], q[0]);
xor (d[10], q[10], andy[9]);

//11
and (andy[10], q[10], q[9], q[8], q[7], q[6], q[5], q[4], q[3], q[2], q[1], q[0]);
xor (d[11], q[11], andy[10]);

//12
and (andy[11], q[11], q[10], q[9], q[8], q[7], q[6], q[5], q[4], q[3], q[2], q[1], q[0]);
xor (d[12], q[12], andy[11]);

//13
and (andy[12], q[12], q[11], q[10], q[9], q[8], q[7], q[6], q[5], q[4], q[3], q[2], q[1], q[0]);
xor (d[13], q[13], andy[12]);

//14
and (andy[13], q[13], q[12], q[11], q[10], q[9], q[8], q[7], q[6], q[5], q[4], q[3], q[2], q[1], q[0]);
xor (d[14], q[14], andy[13]);

//15
and (andy[14], q[14], q[13], q[12], q[11], q[10], q[9], q[8], q[7], q[6], q[5], q[4], q[3], q[2], q[1],
q[0]);
xor (d[15], q[15], andy[14]);

//16
and (andy[15], q[15], q[14], q[13], q[12], q[11], q[10], q[9], q[8], q[7], q[6], q[5], q[4], q[3], q[2],
q[1], q[0]);
xor (d[16], q[16], andy[15]);

//17
and (andy[16], q[16], q[15], q[14], q[13], q[12], q[11], q[10], q[9], q[8], q[7], q[6], q[5], q[4], q[3],
q[2], q[1], q[0]);
xor (d[17], q[17], andy[16]);

//18
and (andy[17], q[17], q[16], q[15], q[14], q[13], q[12], q[11], q[10], q[9], q[8], q[7], q[6], q[5], q[4],
q[3], q[2], q[1], q[0]);
xor (d[18], q[18], andy[17]);

//19
and (andy[18], q[18], q[17], q[16], q[15], q[14], q[13], q[12], q[11], q[10], q[9], q[8], q[7], q[6], q[5],
q[4], q[3], q[2], q[1], q[0]);
xor (d[19], q[19], andy[18]);

//20
and (andy[19], q[19], q[18], q[17], q[16], q[15], q[14], q[13], q[12], q[11], q[10], q[9], q[8], q[7],
q[6], q[5], q[4], q[3], q[2], q[1], q[0]);
xor (d[20], q[20], andy[19]);

//21
and (andy[20], q[20], q[19], q[18], q[17], q[16], q[15], q[14], q[13], q[12], q[11], q[10], q[9], q[8],
q[7], q[6], q[5], q[4], q[3], q[2], q[1], q[0]);
xor (d[21], q[21], andy[20]);

//22
and (andy[21], q[21], q[20], q[19], q[18], q[17], q[16], q[15], q[14], q[13], q[12], q[11], q[10], q[9],
q[8], q[7], q[6], q[5], q[4], q[3], q[2], q[1], q[0]);
xor (d[22], q[22], andy[21]);

//23
and (andy[22], q[22], q[21], q[20], q[19], q[18], q[17], q[16], q[15], q[14], q[13], q[12], q[11], q[10],
q[9], q[8], q[7], q[6], q[5], q[4], q[3], q[2], q[1], q[0]);
xor (d[23], q[23], andy[22]);
//24
and (andy[23], q[23], q[22], q[21], q[20], q[19], q[18], q[17], q[16], q[15], q[14], q[13], q[12], q[11],
q[10], q[9], q[8], q[7], q[6], q[5], q[4], q[3], q[2], q[1], q[0]);
xor (d[24], q[24], andy[23]);

//25
and (andy[24], q[24], q[23], q[22], q[21], q[20], q[19], q[18], q[17], q[16], q[15], q[14], q[13], q[12],
q[11], q[10], q[9], q[8], q[7], q[6], q[5], q[4], q[3], q[2], q[1], q[0]);
xor (d[25], q[25], andy[24]);

//26
and (andy[25], q[25], q[24], q[23], q[22], q[21], q[20], q[19], q[18], q[17], q[16], q[15], q[14], q[13],
q[12], q[11], q[10], q[9], q[8], q[7], q[6], q[5], q[4], q[3], q[2], q[1], q[0]);
xor (d[26], q[26], andy[25]);

//27
and (andy[26], q[26], q[25], q[24], q[23], q[22], q[21], q[20], q[19], q[18], q[17], q[16], q[15], q[14],
q[13], q[12], q[11], q[10], q[9], q[8], q[7], q[6], q[5], q[4], q[3], q[2], q[1], q[0]);
xor (d[27], q[27], andy[26]);

endmodule
