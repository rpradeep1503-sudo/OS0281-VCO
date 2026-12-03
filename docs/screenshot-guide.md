# Screenshot & figure guide

Every image referenced (or planned) by the documentation, with the exact way to
produce it. Save all screenshots as **PNG**, crop to the relevant window, and
use a light theme so they read well on GitHub.

> I cannot capture these from your Linux machine — run the commands below there
> and drop the files into `docs/images/` with the names shown.

## Naming

```text
NN-topic.png        e.g. 10-schematic-top.png
```

Lowercase, hyphens, no spaces.

## Required screenshots

| # | File | Tool | Command / setup | What must be visible |
|---|---|---|---|---|
| 10 | `10-schematic-top.png` | xschem | `xschem vco.spice` → Zoom full, grid off | Whole top schematic: VCO, divider, buffer, pads |
| 11 | `11-schematic-vco.png` | xschem | zoom into the ring | 5 current-starved stages and the `VCTRL` bias |
| 12 | `12-schematic-divider.png` | xschem | zoom into the chain | 4 × `DFCL11` ÷16 |
| 13 | `13-schematic-buffer.png` | xschem | zoom on output | `INVR02` to PAD3 |
| 20 | `20-transient-3v.png` | ngspice / gnuplot | plot `v(CLK)` at `VCTRL=3.0 V` | Stable oscillation, measurable period |
| 21 | `21-transient-divider.png` | ngspice / gnuplot | plot VCO and ÷16 together | 16:1 relationship |
| 22 | `22-pex-waveform.png` | ngspice | post-layout run (optional) | Extracted vs schematic overlay |
| 30 | `30-layout-full.png` | KLayout | `klayout OS0281_VCO_03122026_v0.gds -l "$T/scl_c1d.lyp"` → View → Zoom Fit | Whole 1000 × 1000 µm die |
| 31 | `31-layout-pads.png` | KLayout | zoom (60,50)–(220,430) µm | Marking block + SCL logo, clear gap |
| 32 | `32-layout-vco.png` | KLayout | zoom on the ring | 5 stages, power rails |
| 33 | `33-layout-divider.png` | KLayout | zoom on the divider | Four flip-flops |
| 34 | `34-layout-buffer.png` | KLayout | zoom on buffer + PAD3 | `INVR02`, pad |
| 35 | `35-layout-layers.png` | KLayout | toggle metal1/metal2/poly | Layer stack / routing |
| 40 | `40-drc-clean.png` | KLayout | open the DRC result | **0 violations**, PASS |
| 41 | `41-lvs-match.png` | terminal | `cat reports/*_lvs.log` | `Netlists match` |
| 42 | `42-md5.png` | terminal | `md5sum -c gds/*.md5` | `OK` |
| 50 | `50-silicon-photo.jpg` | camera | after fabrication | Packaged die (later) |
| 51 | `51-measured-sweep.png` | spreadsheet/gnuplot | after measurement | Measured vs pre-layout |

## Taking clean KLayout screenshots

1. Open the GDS with the SCL layer properties.
2. **View → Zoom Fit**.
3. Hide the grid: **View → Show Grid** off.
4. Use a white background: **File → Setup → Display → Background: white**.
5. **File → Save As Image**, choose PNG, 2× scale if available.
6. Crop to the layout, not the whole desktop.

## Taking clean ngspice plots

The logs are text; ngspice can write a raw file and gnuplot can render it:

```spice
.control
run
set filetype=ascii
write vco_3v.raw v(CLK)
.endc
```

```bash
gnuplot -e "set terminal pngcairo size 1400,800; set output 'docs/images/20-transient-3v.png'; \
plot 'vco_3v.raw' using 1:2 with lines title 'CLK'"
```

If you prefer the ngspice GUI, use **Plot → Hardcopy** and save as PNG.

## Footer / caption

In the Markdown that embeds each image, add a one-line caption and the condition:

```markdown
![VCO transient at VCTRL = 3.0 V](images/20-transient-3v.png)
*Pre-layout transient, VDD = 5 V, VCTRL = 3.0 V.*
```

## Checklist

- [ ] 10–13 schematics
- [ ] 20–21 simulation
- [ ] 30–35 layout
- [ ] 40–42 verification evidence
- [ ] 50–51 silicon (later)
