# 07 — Results

## Status

| Milestone | State |
|---|---|
| Pre-layout simulation | ✅ complete |
| Layout | ✅ complete |
| DRC / LVS | ✅ clean |
| Tape-out package | ✅ prepared |
| Fabrication | ⏳ pending |
| Silicon measurement | ⏳ pending |

No measured silicon data exists yet. This page is the place to record it when the
parts come back.

## Expected behaviour

| Parameter | Expected (pre-layout) | Acceptable window |
|---|---|---|
| VCO frequency @ 3.0 V | 164.7 MHz | to be defined after PEX |
| Output frequency @ 3.0 V | 10.29 MHz | ±20 % initial |
| Tuning range | 30.5 – 192.9 MHz | monotonic, no dead zone |
| Supply current @ 3.0 V | ~1.85 mA (9.24 mW / 5 V) | report measured |
| Output swing | rail-to-rail at 5 V | > 4.0 Vpp |

## Measurement plan

### Bench setup

- 5.0 V supply with current limit (start at 20 mA).
- `VCTRL` from a clean DAC or bench supply, 0–5 V.
- `EN` tied high through a pull-up; a jumper to GND to disable.
- PAD3 → oscilloscope (high-Z, short ground lead) or frequency counter.
- Decouple VDD/VSS close to the package.

### Sweep

1. Set `VCTRL = 1.5 V`, enable, wait for stable output.
2. Record frequency, supply current, output amplitude.
3. Step `VCTRL` in 0.5 V increments to 5.0 V.
4. Repeat the sweep on at least three devices (if 20 packaged parts are
   available) to capture spread.
5. Record die-to-die variation and any startup failures.

### Record

| Device | VCTRL | f_out (MHz) | I_supply (mA) | V_pp (V) | Notes |
|---|---:|---:|---:|---:|---|
| #1 | 1.5 | | | | |
| #1 | 2.0 | | | | |
| #1 | 2.5 | | | | |
| #1 | 3.0 | | | | |
| #1 | 3.5 | | | | |
| #1 | 4.0 | | | | |
| #1 | 4.5 | | | | |
| #1 | 5.0 | | | | |

## Post-fabrication updates

When data arrives:

1. Add a `## Measured results` table above.
2. Add `docs/images/40-silicon-photo.jpg` and `41-measured-sweep.png`.
3. Compare measured vs pre-layout in one plot.
4. Note any tuning-range or startup issues.
5. Update the README status table.
