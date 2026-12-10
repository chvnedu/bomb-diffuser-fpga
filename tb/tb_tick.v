`timescale 1ns/1ps
// Scaled constants: hard=10 cycles, easy=20 cycles stand in for
// 100,000,000 / 200,000,000 at 100 MHz.
module tb_tick;
`ifdef VCD
    initial begin $dumpfile("tb_tick.vcd"); $dumpvars(0, tb_tick); end
`endif
    reg clk = 0, en = 0, reset = 0, mode_hard = 1;
    wire tick;
    always #5 clk = ~clk;
    tick_generator #(.HARD_CYCLES(10), .EASY_CYCLES(20)) dut (
        .clk(clk), .en(en), .reset(reset), .mode_hard(mode_hard), .tick(tick));

    integer errors = 0, cycles, ticks;
    task measure(input integer expected, input [127:0] name);
        begin
            cycles = 0; ticks = 0;
            // run until second tick, measure gap between ticks
            while (ticks < 1) begin @(posedge clk); #1; if (tick) ticks = ticks + 1; end
            cycles = 0;
            while (ticks < 2) begin
                @(posedge clk); #1; cycles = cycles + 1;
                if (tick) ticks = ticks + 1;
            end
            $display("%0s tick period = %0d cycles (expected %0d)", name, cycles, expected);
            if (cycles != expected) begin errors = errors + 1;
                $display("FAIL %0s period", name); end
        end
    endtask

    initial begin
        @(negedge clk); reset = 1; en = 1;
        @(negedge clk); reset = 0; mode_hard = 1;
        measure(10, "hard");
        @(negedge clk); reset = 1;
        @(negedge clk); reset = 0; mode_hard = 0;
        measure(20, "easy");
        // en low: no ticks
        @(negedge clk); en = 0; ticks = 0;
        repeat (50) begin @(posedge clk); #1; if (tick) ticks = ticks + 1; end
        if (ticks != 0) begin errors = errors + 1; $display("FAIL tick while disabled"); end
        else $display("PASS no tick while disabled");
        if (errors == 0) $display("TB_TICK PASS");
        else $display("TB_TICK FAIL errors=%0d", errors);
        $finish;
    end
endmodule
