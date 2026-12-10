`timescale 1ns/1ps
module tb_game;
`ifdef VCD
    initial begin $dumpfile("tb_game.vcd"); $dumpvars(0, tb_game); end
`endif
    reg clk = 0, reset = 0, confirm = 0;
    reg [3:0] answer = 0;
    wire [1:0] index;
    wire [3:0] solved;
    wire win, wrong;
    always #5 clk = ~clk;
    // digits: digit0=5 (0101) digit1=9 digit2=0 digit3=7
    theGame dut (.clk(clk), .reset(reset), .confirm_pulse(confirm),
        .binaryAnswer(answer),
        .digit0(4'd5), .digit1(4'd9), .digit2(4'd0), .digit3(4'd7),
        .index(index), .solved(solved), .win(win), .wrong(wrong));

    integer errors = 0;
    task press(input [3:0] ans);
        begin
            @(negedge clk); answer = ans; confirm = 1;
            @(negedge clk); confirm = 0;
            @(negedge clk);
        end
    endtask

    initial begin
        @(negedge clk); reset = 1;
        @(negedge clk); reset = 0;
        // Single-bit matches must NOT advance (submitted bug):
        // digit0=0101, answer 0001 matches bit0 only.
        press(4'b0001);
        if (index !== 0) begin errors = errors + 1;
            $display("FAIL advanced on single-bit match"); end
        else $display("PASS single-bit match does not advance");
        // Three-bit match must not advance either: 0100 vs 0101.
        press(4'b0100);
        if (index !== 0) begin errors = errors + 1;
            $display("FAIL advanced on 3-bit match"); end
        // Full matches advance through all four digits to win.
        press(4'd5);
        if (index !== 1 || solved !== 4'b0001) begin errors = errors + 1;
            $display("FAIL after digit0 index=%0d solved=%b", index, solved); end
        press(4'd9); press(4'd0);
        if (index !== 3) begin errors = errors + 1;
            $display("FAIL index before last digit = %0d", index); end
        press(4'd7);
        if (!win || solved !== 4'b1111) begin errors = errors + 1;
            $display("FAIL win=%b solved=%b", win, solved); end
        else $display("PASS full 4-bit matches advance to win");
        if (errors == 0) $display("TB_GAME PASS");
        else $display("TB_GAME FAIL errors=%0d", errors);
        $finish;
    end
endmodule
