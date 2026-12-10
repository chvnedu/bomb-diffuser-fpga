// seven seg display, scans the 4 digits
`timescale 1ns/1ps

module numberDisplay #(
    parameter SCAN_CYCLES = 100000
) (
    input  wire        clk,
    input  wire [1:0]  mode,  // 0 numbers, 1 BOMB, 2 good, 3 bad
    input  wire [3:0]  digit0,
    input  wire [3:0]  digit1,
    input  wire [3:0]  digit2,
    input  wire [3:0]  digit3,
    input  wire [3:0]  solved,
    output reg  [6:0]  seg,
    output reg  [3:0]  an
);
    reg [31:0] scan_count;
    reg [1:0]  scan;
    initial begin scan_count = 0; scan = 2'd0; end

    always @(posedge clk) begin
        if (scan_count >= SCAN_CYCLES - 1) begin
            scan_count <= 0;
            scan <= scan + 2'd1;
        end else begin
            scan_count <= scan_count + 1;
        end
    end

    wire [6:0] seg0, seg1, seg2, seg3;
    SevenSegDisplay d0 (.digit(digit0), .seg(seg0));
    SevenSegDisplay d1 (.digit(digit1), .seg(seg1));
    SevenSegDisplay d2 (.digit(digit2), .seg(seg2));
    SevenSegDisplay d3 (.digit(digit3), .seg(seg3));

    // letters
    localparam [6:0] SEG_B = 7'b0000011;  // b
    localparam [6:0] SEG_O = 7'b1000000;  // O
    localparam [6:0] SEG_M = 7'b1010000;  // M approx
    localparam [6:0] SEG_G = 7'b0000010;  // G
    localparam [6:0] SEG_o = 7'b0100011;  // o
    localparam [6:0] SEG_d = 7'b0100001;  // d
    localparam [6:0] SEG_A = 7'b0001000;  // A
    localparam [6:0] SEG_BLANK = 7'b1111111;

    reg [6:0] msg3, msg2, msg1, msg0;
    always @* begin
        case (mode)
            2'd1: begin msg3=SEG_B; msg2=SEG_O; msg1=SEG_M; msg0=SEG_B; end
            2'd2: begin msg3=SEG_G; msg2=SEG_o; msg1=SEG_o; msg0=SEG_d; end
            2'd3: begin msg3=SEG_B; msg2=SEG_A; msg1=SEG_d; msg0=SEG_BLANK; end
            default: begin msg3=SEG_BLANK; msg2=SEG_BLANK;
                           msg1=SEG_BLANK; msg0=SEG_BLANK; end
        endcase
    end

    always @* begin
        an = ~(4'b0001 << scan);
        if (mode == 2'd0) begin
            case (scan)
                2'd0: seg = solved[0] ? SEG_BLANK : seg0;
                2'd1: seg = solved[1] ? SEG_BLANK : seg1;
                2'd2: seg = solved[2] ? SEG_BLANK : seg2;
                2'd3: seg = solved[3] ? SEG_BLANK : seg3;
            endcase
        end else begin
            case (scan)
                2'd0: seg = msg0;
                2'd1: seg = msg1;
                2'd2: seg = msg2;
                2'd3: seg = msg3;
            endcase
        end
    end
endmodule
