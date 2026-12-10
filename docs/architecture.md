# Architecture — Bomb Diffuser

Four-digit countdown number-matching game in structural Verilog for the
Basys3 Artix-7 FPGA (100 MHz clock, pin W5). Idle display reads BOMB;
pressing start samples four LFSR-generated digits, lights the 16-LED
countdown bar, and play proceeds digit by digit in binary on the
switches.

![Annotated Basys3 board controls](board-annotated.jpg)

Controls: 1 = hard/easy mode switch, 2 = start, 3 = binary answer
switches (leftmost is the highest bit), 4 = select/confirm,
5 = restart.

## Block diagram

```mermaid
flowchart TD
    CLK["clk 100 MHz (W5)"]
    BTN["start / reset / confirm buttons"] --> DB["debouncer + pulseDetector x3"]
    DB --> STATE["game state registers<br/>idle / running / won / lost"]
    CLK --> PRNG["PRNG x4 — seeded 4-bit LFSRs<br/>taps xor(lfsr[3], lfsr[2]), period 15<br/>values 10-15 rejected on sample"]
    STATE -->|"sample on start pulse"| PRNG
    PRNG --> DIGITS["digit3 digit2 digit1 digit0"]
    CLK --> TICK["tick_generator<br/>28-bit counter, reset on compare<br/>100M cycles hard / 200M easy"]
    STATE -->|"enable while running"| TICK
    TICK -->|"1-cycle tick enable"| LED["ledClock<br/>16-LED thermometer countdown"]
    SW["binaryAnswer switches<br/>W17 W16 V16 V17"] --> GAME["theGame<br/>structural state registers<br/>all-4-bit match advances"]
    DIGITS --> GAME
    DB -->|"confirm pulse"| GAME
    GAME -->|"wrong answer: extra step"| LED
    GAME -->|"win"| STATE
    LED -->|"timer done"| STATE
    DIGITS --> DISP["numberDisplay<br/>1 ms/digit multiplexing<br/>BOMB / good / bad messages"]
    GAME -->|"solved digits blank"| DISP
    STATE -->|"display mode"| DISP
    DISP --> SEG["seg[6:0] / an[3:0]"]
    LED --> LEDS["led[15:0]"]
```

## How it works

- **Digit generation** — four `PRNG` instances free-run at 100 MHz from
  non-shift seeds (0001, 0110, 1011, 1101) advancing every 1/3/5/7 clocks. The LFSR feedback
  `xor(lfsr[3], lfsr[2])` gives the maximal period-15 sequence; on the
  start pulse each instance captures its current value, rejecting
  10–15 so every challenge digit is 0–9.
- **Countdown timing** — `tick_generator` counts to 100,000,000 cycles
  (1 s, hard) or 200,000,000 cycles (2 s, easy), resets on compare,
  and emits a single-cycle tick enable. No derived clocks: every
  module runs on the 100 MHz clock with enables.
- **LED bar** — `ledClock` steps a thermometer decode on each tick,
  turning LEDs off one at a time; a wrong answer adds an extra step.
  Sixteen steps end the game.
- **Answer checking** — `theGame` holds the current digit index and
  solved mask in structural state registers. Advancement requires all
  four switch bits to match the current digit on a debounced confirm
  pulse; solved digits blank on the display.
- **Display** — `numberDisplay` scans the four seven-segment digits at
  1 ms per digit with aligned anode/segment selects, and overrides
  the digits with BOMB (idle), good (win), or bad (timeout) messages.

## Modules

| File | Module | Role |
| --- | --- | --- |
| `src/top_final.v` | `top_final` | Top level: buttons, game state, wiring |
| `src/PRNG.v` | `PRNG` | Seeded 4-bit LFSR digit generator with ≤9 rejection |
| `src/tick_generator.v` | `tick_generator` | Reset-on-compare 1 s / 2 s tick enable |
| `src/ledClock.v` | `ledClock` | 16-LED thermometer countdown |
| `src/theGame.v` | `theGame` | Answer checking, digit index, solved mask |
| `src/numberDisplay.v` | `numberDisplay` | Seven-segment multiplexing and messages |
| `src/SevenSegDisplay.v` | `SevenSegDisplay` | Digit-to-segment truth tables |
| `src/course_library.v` | `mux`, `dff`, `dff_en`, `debouncer`, `pulseDetector` | Recreated equivalents of the course-provided primitives (course-provided, credited here) |
| `src/top_final.xdc` | — | Basys3 pin constraints, every port |

## Running the simulations

Requires Icarus Verilog (`iverilog` + `vvp`). From the repo root:

```bash
for tb in tb_prng tb_tick tb_display tb_game tb_top; do
  iverilog -Wall -s $tb -o /tmp/$tb.vvp src/*.v tb/$tb.v
  vvp /tmp/$tb.vvp
done
```

Each testbench prints its checks and a `TB_* PASS` line; captured
output is in [`../sim_results.txt`](../sim_results.txt). Testbenches
use scaled timing constants (for example 10/20-cycle ticks instead of
100M/200M) so full games simulate in microseconds.

For waveform dumps, compile with `-DVCD` and run from a scratch
directory — each testbench writes `<tb>.vcd`:

```bash
iverilog -Wall -DVCD -s tb_top -o /tmp/tb_top.vvp src/*.v tb/tb_top.v
cd /tmp && vvp tb_top.vvp   # writes tb_top.vcd
```

Plotted traces from these dumps are in
[`waveforms.md`](waveforms.md).

## Implementation results (Vivado, Basys3 xc7a35tcpg236-1)

100 MHz clock constraint (10 ns):

- **Timing:** WNS **+4.230 ns**, WHS +0.122 ns, WPWS +4.500 ns —
  0 failing endpoints, all user-specified timing constraints met.
- **Utilization:** 133 slice LUTs (1%), 181 slice registers (1%),
  83 slices, 36 bonded IOB.
- **Power:** 0.085 W total on-chip (0.014 W dynamic, vectorless
  estimate, low confidence).

![Vivado timing summary](vivado-timing.png)

![Vivado utilization](vivado-utilization.png)

![Vivado power summary](vivado-power.png)
