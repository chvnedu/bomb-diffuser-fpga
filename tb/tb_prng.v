`timescale 1ns/1ps
module tb_prng;
`ifdef VCD
    initial begin $dumpfile("tb_prng.vcd"); $dumpvars(0, tb_prng); end
`endif
    reg clk = 0, sample = 0;
    wire [3:0] digit0, digit1, digit2, digit3;
    wire [3:0] lfsr0;
    always #5 clk = ~clk;

    PRNG #(.SEED(4'b0001), .STEP_EVERY(1)) p0 (.clk(clk), .sample(sample), .digit(digit0), .lfsr_out(lfsr0));
    PRNG #(.SEED(4'b0110), .STEP_EVERY(3)) p1 (.clk(clk), .sample(sample), .digit(digit1), .lfsr_out());
    PRNG #(.SEED(4'b1011), .STEP_EVERY(5)) p2 (.clk(clk), .sample(sample), .digit(digit2), .lfsr_out());
    PRNG #(.SEED(4'b1101), .STEP_EVERY(7)) p3 (.clk(clk), .sample(sample), .digit(digit3), .lfsr_out());

    integer i, errors = 0;
    reg [3:0] seen [0:14];
    reg [3:0] first;
    initial begin
        // Period check: sequence must repeat after exactly 15 clocks,
        // never hit 0000, and visit 15 distinct nonzero states.
        @(negedge clk); first = lfsr0; seen[0] = lfsr0;
        for (i = 1; i < 15; i = i + 1) begin
            @(negedge clk); seen[i] = lfsr0;
            if (lfsr0 == 4'b0000) begin errors = errors + 1;
                $display("FAIL lock-up at step %0d", i); end
        end
        @(negedge clk);
        if (lfsr0 !== first) begin errors = errors + 1;
            $display("FAIL period: after 15 clocks %b != start %b", lfsr0, first); end
        else $display("PASS LFSR period 15, start=%b", first);
        // Distinctness
        begin : distinct
            integer a, b;
            for (a = 0; a < 15; a = a + 1)
                for (b = a + 1; b < 15; b = b + 1)
                    if (seen[a] === seen[b]) begin errors = errors + 1;
                        $display("FAIL duplicate state %b", seen[a]); end
        end
        // Sample many times: digits always 0-9, instances differ at
        // least sometimes (identical-instance bug check).
        begin : sampling
            integer differ;
            differ = 0;
            for (i = 0; i < 50; i = i + 1) begin
                @(negedge clk); sample = 1;
                @(negedge clk); sample = 0;
                repeat (4) @(negedge clk);
                if (digit0 > 9 || digit1 > 9 || digit2 > 9 || digit3 > 9) begin
                    errors = errors + 1;
                    $display("FAIL digit >9: %0d %0d %0d %0d",
                             digit0, digit1, digit2, digit3);
                end
                if (!(digit0==digit1 && digit1==digit2 && digit2==digit3))
                    differ = differ + 1;
                repeat (3) @(negedge clk);
            end
            $display("sampled digits example: %0d %0d %0d %0d, non-identical sets: %0d/50",
                     digit0, digit1, digit2, digit3, differ);
            if (differ == 0) begin errors = errors + 1;
                $display("FAIL all four digits always identical"); end
        end
        if (errors == 0) $display("TB_PRNG PASS");
        else $display("TB_PRNG FAIL errors=%0d", errors);
        $finish;
    end
endmodule
