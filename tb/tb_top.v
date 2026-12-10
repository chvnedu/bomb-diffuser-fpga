`timescale 1ns/1ps
// Full-game test with scaled timing: hard tick=30 cycles, easy=60,
// scan=2, debounce=2.
module tb_top;
`ifdef VCD
    initial begin $dumpfile("tb_top.vcd"); $dumpvars(0, tb_top); end
`endif
    reg clk = 0, start = 0, reset = 0, modeSwitch = 1, confirm = 0;
    reg [3:0] answer = 0;
    wire [15:0] led;
    wire [6:0] seg;
    wire [3:0] an;
    always #5 clk = ~clk;

    top_final #(.HARD_CYCLES(30), .EASY_CYCLES(60),
                .SCAN_CYCLES(2), .DEBOUNCE_CYCLES(2)) dut (
        .clk(clk), .start(start), .reset(reset), .modeSwitch(modeSwitch),
        .binaryAnswer(answer), .confirmAnswer(confirm),
        .led(led), .seg(seg), .an(an));

    integer errors = 0, i;
    task press_start; begin
        @(negedge clk); start = 1; repeat (8) @(negedge clk); start = 0;
        repeat (8) @(negedge clk);
    end endtask
    task press_reset; begin
        @(negedge clk); reset = 1; repeat (8) @(negedge clk); reset = 0;
        repeat (8) @(negedge clk);
    end endtask
    task press_confirm(input [3:0] ans); begin
        @(negedge clk); answer = ans; confirm = 1;
        repeat (8) @(negedge clk); confirm = 0;
        repeat (8) @(negedge clk);
    end endtask

    initial begin
        repeat (5) @(negedge clk);
        if (dut.display_mode !== 2'd1) begin errors = errors + 1;
            $display("FAIL idle mode != BOMB (%0d)", dut.display_mode); end
        // --- Win path ---
        press_start;
        if (!dut.running) begin errors = errors + 1;
            $display("FAIL not running after start"); end
        $display("digits: %0d %0d %0d %0d (digit3..digit0)",
                 dut.digit3, dut.digit2, dut.digit1, dut.digit0);
        if (dut.digit0 > 9 || dut.digit1 > 9 || dut.digit2 > 9 || dut.digit3 > 9) begin
            errors = errors + 1; $display("FAIL digit out of range"); end
        // Wrong answer first: must not advance.
        press_confirm(dut.digit0 ^ 4'b0001);
        if (dut.index !== 0) begin errors = errors + 1;
            $display("FAIL advanced on wrong answer"); end
        press_confirm(dut.digit0);
        press_confirm(dut.digit1);
        press_confirm(dut.digit2);
        press_confirm(dut.digit3);
        repeat (5) @(negedge clk);
        if (!dut.won || dut.display_mode !== 2'd2) begin errors = errors + 1;
            $display("FAIL win path won=%b mode=%0d", dut.won, dut.display_mode); end
        else $display("PASS win path, display=good");
        // --- Timeout path ---
        press_reset;
        press_start;
        // 16 LEDs * 30 cycles + margin
        for (i = 0; i < 700 && !dut.lost; i = i + 1) @(negedge clk);
        if (!dut.lost || led !== 16'h0000 || dut.display_mode !== 2'd3) begin
            errors = errors + 1;
            $display("FAIL timeout lost=%b led=%h mode=%0d",
                     dut.lost, led, dut.display_mode);
        end else $display("PASS timeout path, all LEDs off, display=bad");
        if (errors == 0) $display("TB_TOP PASS");
        else $display("TB_TOP FAIL errors=%0d", errors);
        $finish;
    end
endmodule
