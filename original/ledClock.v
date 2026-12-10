// Extracted verbatim-ish from EECE 251 Labs PDF export (submitted version, known bugs preserved)
module ledClock(
input clk,
input startButton,
input resetButton,
output [15:0] led

);

wire [3:0] q;
wire [3:0] d;
wire [2:0] andq;
wire [3:0] notq;
wire [7:0] randomLogic;
wire [3:0] startReset;
wire [3:0] startPause;


// not all of them
not(notq[0], q[0]);
not(notq[1], q[1]);
not(notq[2], q[2]);
not(notq[3], q[3]);

//state logic
not (d[0], q[0]);

and (andq[0], q[0], 1'b1);
xor (d[1], q[1], andq[0]);

and (andq[1], q[1], q[0]);
xor (d[2], q[2], andq[1]);

and (andq[2], q[2], q[1], q[0]);
xor (d[3], q[3], andq[2]);

//right to left
assign led[0] = 1'b1;

or(led[1], notq[3], notq[2], notq[1], notq[0]);

or(led[2], notq[3], notq[2], notq[1]);

and (randomLogic[0], notq[1], notq[0]); // q1'q0'
or(led[3], notq[3], notq[2], randomLogic[0]);
or(led[4], notq[3], notq[2]);

and (randomLogic[1], notq[2], notq[1]); // q2'q1'
and (randomLogic[2], notq[2], notq[0]); // q2'q0'
or(led[5], notq[3], randomLogic[1], randomLogic[2]);

or(led[6], notq[3], randomLogic[1]);

and (randomLogic[3], notq[2], notq[1], notq[0]); //q2'q1'q0'
or(led[7], notq[3], randomLogic[3]);

assign led[8] = notq[3];

or (randomLogic[4], notq[2], notq[1], notq[0]); // q2'+q1'+q0'
and(led[9], notq[3], randomLogic[4]);

or (randomLogic[5], notq[2], notq[1]); // q2' + q1'
and(led[10], notq[3], randomLogic[5]);

or (randomLogic[6], notq[2], randomLogic[0]); // q2' + q1'q0'
and(led[11], notq[3], randomLogic[6]);


and(led[12], notq[3], notq[2]);

or (randomLogic[7], randomLogic[1], randomLogic[2]); // q2'q1'+q2'q0'
and(led[13], notq[3], randomLogic[7]);


and(led[14], notq[3], notq[2], notq[1]);

and(led[15], notq[3], notq[2], notq[1], notq[0]);

mux #(3,1) startReset0 (
     .data_out(startReset[0]),
     .select_in({resetButton, startButton}),
     .data_in( {1'b0, d[0], q[0]} )
);

mux #(3,1) startReset1 (
     .data_out(startReset[1]),
     .select_in({resetButton, startButton}),
     .data_in( {1'b0, d[1], q[1]} )
);

mux #(3,1) startReset2 (
     .data_out(startReset[2]),
     .select_in({resetButton, startButton}),
     .data_in( {1'b0, d[2], q[2]} )
);

mux #(3,1) startReset3 (
     .data_out(startReset[3]),
     .select_in({resetButton, startButton}),
     .data_in( {1'b0, d[3], q[3]} )
);

dff d0(
       .data_out(q[0]),
       .in_D(startReset[0]),
       .in_CLK( clk )
);

dff d1(
       .data_out(q[1]),
       .in_D(startReset[1]),
       .in_CLK( clk )
);

dff d2(
       .data_out(q[2]),
       .in_D(startReset[2]),
       .in_CLK( clk )
);

dff d3(
       .data_out(q[3]),
       .in_D(startReset[3]),
       .in_CLK( clk )
);


endmodule
