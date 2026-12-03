# 03 — Simulation

## Summary

All numbers in this repository are **pre-layout** ngspice results. No silicon
measurement exists yet.

| VCTRL (V) | VCO (MHz) | PAD3 ÷16 (MHz) | Supply power (mW) |
|---:|---:|---:|---:|
| 1.5 | 30.4693 | 1.9043 | 2.42035 |
| 2.0 | 92.4871 | 5.7804 | 5.17242 |
| 2.5 | 140.0670 | 8.7542 | 7.42161 |
| **3.0** | **164.6740** | **10.2921** | **9.23808** |
| 3.5 | 177.8040 | 11.1128 | 10.8296 |
| 4.0 | 185.1570 | 11.5723 | 11.9198 |
| 4.5 | 189.6650 | 11.8541 | 12.5866 |
| 5.0 | 192.8690 | 12.0543 | 13.0493 |

![Frequency sweep](images/frequency_sweep.svg)

**Tuning range**

- VCO: **30.47 – 192.87 MHz**
- Buffered output: **1.90 – 12.05 MHz**
- Nominal at `VCTRL = 3.0 V`: **164.67 MHz VCO / 10.29 MHz output**

## Testbench

- Simulator: **ngspice-45**
- PDK models: SCL C1D 1.2 µm, HSPICE `models49` header
- Supply: **VDD = 5 V**
- `VCTRL` swept from **1.5 V to 5.0 V** in 0.5 V steps
- Frequency extracted from the transient waveform (period measurement, then
  `f = 1/T`; the divider output uses 10 periods for accuracy)
- Power measured from the average supply current

The testbench measures the **period** and converts it, rather than counting
edges, so the result is insensitive to the transient stop time:

```spice
meas tran period_r trig v(CLK) val=2.5 rise=2 targ v(CLK) val=2.5 rise=12
meas tran ro_freq param='10/period_r'
```

## Reproduce

```bash
cd hardware/simulation
ngspice -b vco.spice | tee vco.log
python3 ../../scripts/plot_frequency.py vco.log
```

`scripts/plot_frequency.py` prints the table above and regenerates
`docs/images/frequency_sweep.svg` if matplotlib is available.

## Second run (`vco_chk.log`)

A confirmation run gave slightly higher values, e.g. 169.55 MHz VCO at 3.0 V
instead of 164.67 MHz. The difference is small but real. The repository reports
the **baseline** run (`vco.log` = `vco_baseline.log`) because those two agree
exactly. If you later determine the check run used the intended conditions,
update this page and the README together — never mix datasets.

## Post-layout / PEX

Post-layout simulation is **not** part of the SCL submission package (GDS + DRC
report + MD5 + signed form). It is still good engineering practice and is
planned:

1. Extract the layout with parasitics in Magic.
2. Run the same testbench with the extracted netlist.
3. Record `f_OSC` and `f_OSC/16` in a second table.
4. Compare against pre-layout and note the shift.

When that is done, add `docs/images/20-pex-waveform.png` and a
`## Post-layout` section here.

## Evidence

Keep these files under `hardware/simulation/`:

- `vco.spice` — testbench
- `vco.log`, `vco_baseline.log`, `vco_chk.log` — raw ngspice output
- `vco_div.log` — divider check
- `plot_frequency.py` output or console log
