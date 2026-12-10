// Extracted verbatim-ish from EECE 251 Labs PDF export (submitted version, known bugs preserved)
module theGame(
  input clk,
  input [3:0] binaryAnswer,
  input confirmButton,
  input [3:0] bit0,
  input [3:0] bit1,

    input [3:0] bit2,
    input [3:0] bit3,
    output [3:0] correctDisplay
    );

    wire [2:0] d;
    wire [2:0] q;
    wire [3:0] currentBit;
    wire [3:0] correctBit;
    wire [3:0] wrongBit;
    wire allCorrect;
    wire allWrong;
    wire [2:0] notq;
    wire correctAnswer, wrongAnswer;

    not(notq[0], q[0]);
    not(notq[1], q[1]);
    not(notq[2], q[2]);

    increment(
       .A(q),
       .S(d)
    );

    dff_en ff0 (
        .data_out(q[0]),
        .in_D( d[0] ),
        .in_CLK( clk ),
        .in_EN(correctAnswer)
        );
        dff_en ff1 (
        .data_out(q[1]),
        .in_D( d[1] ),
        .in_CLK( clk ),
        .in_EN(correctAnswer)
        );
        dff_en ff2 (
        .data_out(q[2]),
        .in_D( d[2] ),
        .in_CLK( clk ),
        .in_EN(correctAnswer)
        );

    mux #(4,1) currentBit0 (
       .data_out(currentBit[0]),
       .select_in( {q[1],q[0]} ),
       .data_in( {bit3[0],bit2[0],bit1[0],bit0[0]} )
       );

        mux #(4,1) currentBit1 (
        .data_out(currentBit[1]),
        .select_in( {q[1],q[0]} ),
        .data_in( {bit3[1],bit2[1],bit1[1],bit0[1]} )
        );
        mux #(4,1) currentBit2 (
        .data_out(currentBit[2]),
        .select_in( {q[1],q[0]} ),
        .data_in( {bit3[2],bit2[2],bit1[2],bit0[2]} )
        );
        mux #(4,1) currentBit3 (
        .data_out(currentBit[3]),
        .select_in( {q[1],q[0]} ),
        .data_in( {bit3[3],bit2[3],bit1[3],bit0[3]} )
        );

        wire notCorrect;
    wire currentBitCorrect;

    xnor(correctBit[0], binaryAnswer[0], currentBit[0]);
    xnor(correctBit[1], binaryAnswer[1], currentBit[1]);
    xnor(correctBit[2], binaryAnswer[2], currentBit[2]);
    xnor(correctBit[3], binaryAnswer[3], currentBit[3]);

    mux #(4,1) currentCorrectBit (
    .data_out(currentBitCorrect),
    .select_in({q[1],q[0]}),
    .data_in({correctBit[3], correctBit[2], correctBit[1], correctBit[0]})
    );

    and(correctAnswer, confirmButton, currentBitCorrect);
xor(wrongBit[0], binaryAnswer[0], currentBit[0]);
xor(wrongBit[1], binaryAnswer[1], currentBit[1]);
xor(wrongBit[2], binaryAnswer[2], currentBit[2]);
xor(wrongBit[3], binaryAnswer[3], currentBit[3]);

wire currentBitWrong;
mux #(4,1) currentWrongBit (
.data_out(currentBitWrong),
.select_in({q[1],q[0]}),
.data_in({wrongBit[3], wrongBit[2], wrongBit[1], wrongBit[0]})
);
and(wrongAnswer, confirmButton, currentBitWrong);

wire [3:0] en;
and(en[0], confirmButton, correctBit[0]);
and(en[1], confirmButton, correctBit[1]);
and(en[2], confirmButton, correctBit[2]);
and(en[3], confirmButton, correctBit[3]);

dff_en correctDisplay0(
.data_out(correctDisplay[0]),
.in_D(1'b1),
.in_CLK(clk),
.in_EN(en[0])
);
dff_en correctDisplay1(
.data_out(correctDisplay[1]),
.in_D(1'b1),
.in_CLK(clk),
.in_EN(en[1])
);
dff_en correctDisplay2(
.data_out(correctDisplay[2]),
.in_D(1'b1),
.in_CLK(clk),
.in_EN(en[2])
);

dff_en correctDisplay3(
.data_out(correctDisplay[3]),
.in_D(1'b1),
.in_CLK(clk),
.in_EN(en[3])
);
endmodule
