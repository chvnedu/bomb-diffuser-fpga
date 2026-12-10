// tick for the LED timer, hard is faster
`timescale 1ns/1ps

module tick_generator #(
    parameter HARD_CYCLES = 100000000,  // 1 sec
    parameter EASY_CYCLES = 200000000   // 2 sec
) (
    input  wire clk,
    input  wire en,
    input  wire reset,
    input  wire mode_hard,
    output reg  tick
);
    reg [27:0] q;
    wire [27:0] limit = mode_hard ? (HARD_CYCLES - 1) : (EASY_CYCLES - 1);

    initial begin q = 28'd0; tick = 1'b0; end

    always @(posedge clk) begin
        tick <= 1'b0;
        if (reset) begin
            q <= 28'd0;
        end else if (en) begin
            if (q >= limit) begin
                q    <= 28'd0;
                tick <= 1'b1;
            end else begin
                q <= q + 28'd1;
            end
        end
    end
endmodule
