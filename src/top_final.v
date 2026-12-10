// Bomb Diffuser top level
`timescale 1ns/1ps

module top_final #(
    parameter HARD_CYCLES = 100000000,
    parameter EASY_CYCLES = 200000000,
    parameter SCAN_CYCLES = 100000,
    parameter DEBOUNCE_CYCLES = 1000000
) (
    input  wire        clk,
    input  wire        start,
    input  wire        reset,
    input  wire        modeSwitch,  // up = hard
    input  wire [3:0]  binaryAnswer,
    input  wire        confirmAnswer,
    output wire [15:0] led,
    output wire [6:0]  seg,
    output wire [3:0]  an
);
    // debounce the buttons
    wire start_clean, reset_clean, confirm_clean;
    wire start_pulse, reset_pulse, confirm_pulse;
    debouncer #(DEBOUNCE_CYCLES) db_start   (.clk(clk), .PB(start),
                                             .PB_up(start_clean));
    debouncer #(DEBOUNCE_CYCLES) db_reset   (.clk(clk), .PB(reset),
                                             .PB_up(reset_clean));
    debouncer #(DEBOUNCE_CYCLES) db_confirm (.clk(clk), .PB(confirmAnswer),
                                             .PB_up(confirm_clean));
    pulseDetector pd_start   (.clk(clk), .button(start_clean),
                              .pulse(start_pulse));
    pulseDetector pd_reset   (.clk(clk), .button(reset_clean),
                              .pulse(reset_pulse));
    pulseDetector pd_confirm (.clk(clk), .button(confirm_clean),
                              .pulse(confirm_pulse));

    reg running, won, lost;
    initial begin running = 0; won = 0; lost = 0; end

    wire [3:0] digit0, digit1, digit2, digit3;
    // different seeds and rates for each digit
    PRNG #(.SEED(4'b0001), .STEP_EVERY(1)) prng0
        (.clk(clk), .sample(start_pulse), .digit(digit0), .lfsr_out());
    PRNG #(.SEED(4'b0110), .STEP_EVERY(3)) prng1
        (.clk(clk), .sample(start_pulse), .digit(digit1), .lfsr_out());
    PRNG #(.SEED(4'b1011), .STEP_EVERY(5)) prng2
        (.clk(clk), .sample(start_pulse), .digit(digit2), .lfsr_out());
    PRNG #(.SEED(4'b1101), .STEP_EVERY(7)) prng3
        (.clk(clk), .sample(start_pulse), .digit(digit3), .lfsr_out());

    wire tick;
    tick_generator #(.HARD_CYCLES(HARD_CYCLES), .EASY_CYCLES(EASY_CYCLES))
    ticker (.clk(clk), .en(running), .reset(start_pulse),
            .mode_hard(modeSwitch), .tick(tick));

    wire [1:0] index;
    wire [3:0] solved;
    wire win, wrong;
    theGame game (.clk(clk), .reset(start_pulse),
                  .confirm_pulse(confirm_pulse && running),
                  .binaryAnswer(binaryAnswer),
                  .digit0(digit0), .digit1(digit1),
                  .digit2(digit2), .digit3(digit3),
                  .index(index), .solved(solved),
                  .win(win), .wrong(wrong));

    // wrong answer costs an extra LED
    wire timer_done;
    ledClock led_timer (.clk(clk), .tick(tick || wrong),
                        .reset(start_pulse), .led(led),
                        .done(timer_done));

    always @(posedge clk) begin
        if (reset_pulse) begin
            running <= 1'b0; won <= 1'b0; lost <= 1'b0;
        end else if (start_pulse) begin
            running <= 1'b1; won <= 1'b0; lost <= 1'b0;
        end else if (running && win) begin
            running <= 1'b0; won <= 1'b1;
        end else if (running && timer_done) begin
            running <= 1'b0; lost <= 1'b1;
        end
    end

    wire [1:0] display_mode = won  ? 2'd2 :
                              lost ? 2'd3 :
                              running ? 2'd0 : 2'd1;
    numberDisplay #(.SCAN_CYCLES(SCAN_CYCLES)) display (
        .clk(clk), .mode(display_mode),
        .digit0(digit0), .digit1(digit1),
        .digit2(digit2), .digit3(digit3),
        .solved(solved), .seg(seg), .an(an));
endmodule
