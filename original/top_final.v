// Extracted verbatim-ish from EECE 251 Labs PDF export (submitted version, known bugs preserved)
module top_final (
input clk,
input start, // Button W19
input reset, // Button U17
input modeSwitch, // Switch R2
input [3:0] binaryAnswer, // Switches W17, W16, V16, V17
input confirmAnswer, // Button T17
output [15:0] led, // Leds L1 to U16
output [6:0] seg,
output [3:0] an
);


wire [1:0] cleanButton;
wire [1:0] pulseDetected;
wire notstartButton;
wire notresetButton;
wire startButton;
wire resetButton;
wire finalClk;
wire [26:0] qCounter;
wire modeSelected;
wire clk_div;

not (notstartButton, startButton);
not (notresetButton, resetButton);
not (finalClk, clk_div);

debouncer clean(
   .clk(clk),
   .PB(start),
   .PB_up(cleanButton[0])
);

pulseDetector detectPulse(
   .clk(clk),
   .button(cleanButton[0]),
   .pulse(pulseDetected[0])
);

debouncer clean1(
  .clk(clk),
  .PB(reset),
  .PB_up(cleanButton[1])
);




pulseDetector detectPulse1(
   .clk(clk),
   .button(cleanButton[1]),
   .pulse(pulseDetected[1])
);


dff_en StartPauseButton (
      .data_out(startButton),
      .in_D(notstartButton),
      .in_CLK(clk),
      .in_EN(pulseDetected[0])
);

dff_en ResetButton (
      .data_out(resetButton),
      .in_D(notresetButton),
      .in_CLK(clk),
      .in_EN(pulseDetected[1])
);

upCounter allClock(
   .clk(clk),
   .q(qCounter),
   .en(startButton)
);

modeSelect modeTime(
   .q(qCounter),
   .mode(modeSwitch),
   .eq(modeSelected)
);

dff_en clockDivided (
      .data_out(clk_div),
      .in_D( finalClk ),
      .in_CLK( clk ),
      .in_EN(modeSelected)
);
ledClock ledTimer(
   .clk(clk_div),
   .startButton(startButton),
   .resetButton(resetButton),
   .led(led)
);

wire [3:0] digit0;
wire [3:0] digit1;
wire [3:0] digit2;
wire [3:0] digit3;
wire [6:0] number0;
wire [6:0] number1;
wire [6:0] number2;
wire [6:0] number3;

PRNG digits0 (
  .clk(clk_div),
  .startButton(startButton),
  .resetButton(resetButton),
  .digit(digit0)
  );

SevenSegDisplay numbers0(
  .digit(digit0),
  .seg(number0)
  );

PRNG digits1 (
  .clk(clk_div),
  .startButton(startButton),
  .digit(digit1)
  );

SevenSegDisplay numbers1(
  .digit(digit1),
  .seg(number1)
  );

PRNG digits2 (
  .clk(clk_div),
  .startButton(startButton),
  .digit(digit2)
  );
SevenSegDisplay numbers2(
  .digit(digit2),
  .seg(number2)
  );

PRNG digits3 (
  .clk(clk_div),
  .startButton(startButton),
  .digit(digit3)
  );

SevenSegDisplay numbers3(
  .digit(digit3),
  .seg(number3)
  );

numberDisplay cycleThem(
   .clk(clk_div),
   .startButton(startButton),
   .number0(number0),
   .number1(number1),
   .number2(number2),
   .number3(number3),
   .seg(seg),
   .an(an)
);

endmodule
