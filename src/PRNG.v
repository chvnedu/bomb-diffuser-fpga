// LFSR digit generator, values over 9 get rejected
`timescale 1ns/1ps

module PRNG #(parameter [3:0] SEED = 4'b0001,
              parameter STEP_EVERY = 1) (
    input  wire       clk,
    input  wire       sample,
    output reg  [3:0] digit,
    output wire [3:0] lfsr_out
);
    reg [3:0] lfsr;
    reg       pending;
    reg [7:0] step_count;
    wire      feedback;
    wire      more_than_nine;
    wire      allow;

    xor fb (feedback, lfsr[3], lfsr[2]);
    // check for 10-15
    wire two_four;
    or  or_tf (two_four, lfsr[2], lfsr[1]);
    and and_mn (more_than_nine, lfsr[3], two_four);
    not not_allow (allow, more_than_nine);

    assign lfsr_out = lfsr;

    initial begin
        lfsr    = (SEED == 4'b0000) ? 4'b0001 : SEED;
        digit      = 4'd0;
        pending    = 1'b0;
        step_count = 8'd0;
    end

    always @(posedge clk) begin
        if (step_count >= STEP_EVERY - 1) begin
            step_count <= 8'd0;
            lfsr <= {lfsr[2], lfsr[1], lfsr[0], feedback};
        end else begin
            step_count <= step_count + 8'd1;
        end
        if (sample)
            pending <= 1'b1;
        if ((pending || sample) && allow) begin
            digit   <= lfsr;
            pending <= 1'b0;
        end
    end
endmodule
