// LED countdown bar
`timescale 1ns/1ps

module ledClock (
    input  wire        clk,
    input  wire        tick,
    input  wire        reset,
    output reg  [15:0] led,
    output reg         done
);
    reg [4:0] elapsed;

    initial begin elapsed = 5'd0; led = 16'hFFFF; done = 1'b0; end

    always @(posedge clk) begin
        if (reset) begin
            elapsed <= 5'd0;
            done    <= 1'b0;
        end else if (tick && elapsed < 5'd16) begin
            elapsed <= elapsed + 5'd1;
            if (elapsed == 5'd15) done <= 1'b1;
        end
    end

    integer i;
    always @* begin
        for (i = 0; i < 16; i = i + 1)
            led[i] = (i < (16 - elapsed));
    end
endmodule
