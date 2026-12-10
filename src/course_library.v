// course library modules (mux, dff, debouncer)
`timescale 1ns/1ps

module mux #(parameter INPUTS = 2, parameter WIDTH = 1) (
    input  wire [INPUTS*WIDTH-1:0] data_in,
    input  wire [$clog2(INPUTS)-1:0] select_in,
    output wire [WIDTH-1:0] data_out
);
    assign data_out = (select_in < INPUTS)
        ? data_in[select_in*WIDTH +: WIDTH]
        : {WIDTH{1'b0}};
endmodule

module dff (
    input  wire in_D,
    input  wire in_CLK,
    output reg  data_out
);
    initial data_out = 1'b0;
    always @(posedge in_CLK) data_out <= in_D;
endmodule

module dff_en (
    input  wire in_D,
    input  wire in_CLK,
    input  wire in_EN,
    output reg  data_out
);
    initial data_out = 1'b0;
    always @(posedge in_CLK) if (in_EN) data_out <= in_D;
endmodule

// debouncer for the buttons
module debouncer #(parameter STABLE_CYCLES = 1000000) (
    input  wire clk,
    input  wire PB,
    output reg  PB_up
);
    reg [31:0] count;
    reg sync0, sync1;
    initial begin PB_up = 1'b0; count = 0; sync0 = 0; sync1 = 0; end
    always @(posedge clk) begin
        sync0 <= PB;
        sync1 <= sync0;
        if (sync1 == PB_up) begin
            count <= 0;
        end else if (count >= STABLE_CYCLES - 1) begin
            PB_up <= sync1;
            count <= 0;
        end else begin
            count <= count + 1;
        end
    end
endmodule

module pulseDetector (
    input  wire clk,
    input  wire button,
    output wire pulse
);
    wire previous;
    dff_en prev_ff (.data_out(previous), .in_D(button),
                    .in_CLK(clk), .in_EN(1'b1));
    and pulse_and (pulse, button, ~previous);
endmodule
