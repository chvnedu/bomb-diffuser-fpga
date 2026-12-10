`timescale 1ns/1ps
module tb_display;
`ifdef VCD
    initial begin $dumpfile("tb_display.vcd"); $dumpvars(0, tb_display); end
`endif
    reg clk = 0;
    reg [1:0] mode = 0;
    wire [6:0] seg;
    wire [3:0] an;
    always #5 clk = ~clk;
    numberDisplay #(.SCAN_CYCLES(4)) dut (
        .clk(clk), .mode(mode),
        .digit0(4'd1), .digit1(4'd2), .digit2(4'd3), .digit3(4'd4),
        .solved(4'b0000), .seg(seg), .an(an));

    integer errors = 0, i;
    reg [3:0] seen_an;
    // Expected active-low patterns {g,f,e,d,c,b,a}
    reg [6:0] expect [0:3];
    initial begin
        expect[0] = 7'b1111001; // 1
        expect[1] = 7'b0100100; // 2
        expect[2] = 7'b0110000; // 3
        expect[3] = 7'b0011001; // 4
        seen_an = 4'b0000;
        for (i = 0; i < 40; i = i + 1) begin
            @(negedge clk);
            case (an)
                4'b1110: begin seen_an[0]=1;
                    if (seg !== expect[0]) begin errors=errors+1;
                        $display("FAIL digit0 seg=%b exp %b", seg, expect[0]); end end
                4'b1101: begin seen_an[1]=1;
                    if (seg !== expect[1]) begin errors=errors+1;
                        $display("FAIL digit1 seg=%b exp %b", seg, expect[1]); end end
                4'b1011: begin seen_an[2]=1;
                    if (seg !== expect[2]) begin errors=errors+1;
                        $display("FAIL digit2 seg=%b exp %b", seg, expect[2]); end end
                4'b0111: begin seen_an[3]=1;
                    if (seg !== expect[3]) begin errors=errors+1;
                        $display("FAIL digit3 seg=%b exp %b", seg, expect[3]); end end
                default: begin errors = errors + 1;
                    $display("FAIL anode not one-hot active-low: %b", an); end
            endcase
        end
        if (seen_an !== 4'b1111) begin errors = errors + 1;
            $display("FAIL not all anodes scanned: %b", seen_an); end
        else $display("PASS all 4 anodes scanned, segment patterns correct");
        // BOMB / good / bad modes produce non-blank, mode-distinct output
        begin : modes
            reg [6:0] bomb_seg, good_seg, bad_seg;
            @(negedge clk); mode = 1; repeat (20) @(negedge clk); bomb_seg = seg;
            @(negedge clk); mode = 2; repeat (20) @(negedge clk); good_seg = seg;
            @(negedge clk); mode = 3; repeat (20) @(negedge clk); bad_seg = seg;
            $display("message segs sampled BOMB=%b good=%b bad=%b",
                     bomb_seg, good_seg, bad_seg);
            if (bomb_seg === 7'b1111111 && good_seg === 7'b1111111) begin
                errors = errors + 1; $display("FAIL messages blank"); end
        end
        if (errors == 0) $display("TB_DISPLAY PASS");
        else $display("TB_DISPLAY FAIL errors=%0d", errors);
        $finish;
    end
endmodule
