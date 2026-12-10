# Simulation waveforms

Plots rendered from VCD dumps of the `tb/` testbenches (Icarus Verilog,
`-DVCD`; see [`architecture.md`](architecture.md) for commands).
Testbenches use scaled timing constants so full games run in
microseconds of simulated time. All five testbenches pass; captured
console output is in [`../sim_results.txt`](../sim_results.txt).

## LFSR digit generation — `tb_prng`

Four seeded LFSRs free-run and are sampled into digits 0–9 (values
10–15 rejected). Period verified at exactly 15 states with no 0000
lock-up; sampled digit sets were non-identical in 50/50 trials.

![LFSR waveform](waveform-prng.png)

## Tick generator — `tb_tick`

Scaled constants: 10-cycle hard ticks, then 20-cycle easy ticks after
`mode_hard` drops. One-cycle tick pulses, counter resets on compare,
no ticks while disabled.

![Tick waveform](waveform-tick.png)

## Game checking — `tb_game`

Single-bit and partial matches hold the digit index; full 4-bit
matches advance it, set the solved mask, and raise `win` after the
fourth digit.

![Game waveform](waveform-game.png)

## Display multiplexing — `tb_display`

Anodes scan one-hot active-low across all four digits with correct
segment patterns per digit and per message mode (BOMB / good / bad).

![Display waveform](waveform-display.png)

## Full game — `tb_top`

Win path first (digits solved, display switches to good), then a
timeout run: the LED thermometer bar steps down to zero and the
display switches to bad. `led` is plotted as a bus value, so each
step down is one LED turning off.

![Top-level waveform](waveform-top.png)
