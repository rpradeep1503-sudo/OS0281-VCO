# 01 — Architecture

## Purpose

OS0281 is a compact analog/mixed-signal test chip that demonstrates:

1. a **tunable on-chip oscillator** in a digital 1.2 µm CMOS process, and
2. a **digital clock divider** that brings the oscillator down to a
   board-measurable range.

It is not a microcontroller or SoC. It is deliberately small so that the whole
design can be documented, verified and reproduced by a single designer.

## Top-level block diagram

![Block diagram](images/architecture.svg)

## Stages

### 1. Current-starved ring VCO

- **Five inverting stages** in a ring. An odd number of inversions gives
  oscillation; five stages set the nominal delay and therefore the frequency.
- Each stage is **current-starved**: a series device limits the current available
  to charge/discharge the next stage's gate capacitance.
- `VCTRL` (PAD1) sets that bias current. More current → faster edges → higher
  frequency.
- `EN` (PAD2) enables or disables the oscillator.

First-order behaviour:

\[
f_{OSC} \;\propto\; \frac{I_{bias}(VCTRL)}{C_{load}\cdot V_{DD}}
\]

so the tuning curve is monotonic but not perfectly linear. The measured
pre-layout curve is in [03 — Simulation](03-simulation.md).

### 2. Divide-by-16

- Four **DFCL11** D flip-flops wired as a ripple counter.
- Each stage divides by 2, so the chain divides by \(2^4 = 16\).
- The divider is asynchronous: the output transitions ripple through the chain.
  This is acceptable here because the final output is a slow, buffered clock, not
  a low-skew synchronous bus.

### 3. Output buffer

- One **INVR02** inverter drives the divided clock onto PAD3.
- The buffer isolates the divider from the pad capacitance and gives a clean
  logic swing for the package and test board.

## Pad map (6-pin DIP CoB)

| Package pin | Pad | Signal | Direction | Function |
|---:|---|---|---|---|
| 1 | PAD4 | — | — | Spare / not connected |
| 2 | — | VDD | Power | 5 V supply |
| 3 | PAD1 | `VCTRL` | Input | Analog tuning voltage |
| 4 | PAD2 | `EN` | Input | Oscillator enable |
| 5 | — | VSS | Power | Ground |
| 6 | PAD3 | `f_OSC / 16` | Output | Buffered divided clock |

All pad openings are the standard SCL **90 µm × 90 µm** at the standard
1 mm-frame coordinates. See [04 — Layout](04-layout.md).

## Design rules of thumb

| Quantity | Expression | Nominal |
|---|---|---|
| VCO frequency | `f_OSC` | 164.7 MHz @ 3.0 V |
| Output frequency | `f_OSC / 16` | 10.29 MHz @ 3.0 V |
| Output period | `16 / f_OSC` | 97.2 ns @ 3.0 V |
| Tuning range | `f(5.0 V) − f(1.5 V)` | 30.47 – 192.87 MHz |
| Supply | `VDD` | 5 V |

## What is intentionally *not* on chip

- No bandgap, no LDO, no bias generator — `VCTRL` is supplied externally.
- No start-up circuit — the ring self-starts.
- No level shifters — the core and pads share the 5 V domain.
- No digital control bus — only two control pins.

These omissions keep the die small and make the design suitable as a first
open-source tape-out.
