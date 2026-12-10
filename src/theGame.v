// checks the binary answer digit by digit
`timescale 1ns/1ps

module theGame (
    input  wire       clk,
    input  wire       reset,
    input  wire       confirm_pulse,
    input  wire [3:0] binaryAnswer,
    input  wire [3:0] digit0,
    input  wire [3:0] digit1,
    input  wire [3:0] digit2,
    input  wire [3:0] digit3,
    output reg  [1:0] index,
    output reg  [3:0] solved,
    output reg        win,
    output reg        wrong
);
    wire [3:0] current;
    mux #(4,4) pick_digit (
        .data_in({digit3, digit2, digit1, digit0}),
        .select_in(index),
        .data_out(current)
    );

    wire [3:0] bit_match;
    xnor m0 (bit_match[0], binaryAnswer[0], current[0]);
    xnor m1 (bit_match[1], binaryAnswer[1], current[1]);
    xnor m2 (bit_match[2], binaryAnswer[2], current[2]);
    xnor m3 (bit_match[3], binaryAnswer[3], current[3]);

    wire all_match;
    and all_and (all_match, bit_match[0], bit_match[1],
                 bit_match[2], bit_match[3]);

    initial begin index = 2'd0; solved = 4'b0000; win = 1'b0; wrong = 1'b0; end

    always @(posedge clk) begin
        wrong <= 1'b0;
        if (reset) begin
            index  <= 2'd0;
            solved <= 4'b0000;
            win    <= 1'b0;
        end else if (confirm_pulse && !win) begin
            if (all_match) begin
                solved[index] <= 1'b1;
                if (index == 2'd3) win <= 1'b1;
                else index <= index + 2'd1;
            end else begin
                wrong <= 1'b1;
            end
        end
    end
endmodule
