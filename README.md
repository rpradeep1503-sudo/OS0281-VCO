# OS0281 — Current-Starved Ring VCO with Divide-by-16

![process](https://img.shields.io/badge/process-SCL%20C1D%201.2%20%C2%B5m-blue?style=flat-square)
![die](https://img.shields.io/badge/die-1.00%20mm%20%C3%97%201.00%20mm-green?style=flat-square)
![output](https://img.shields.io/badge/output-1.90--12.05%20MHz-blueviolet?style=flat-square)
![DRC](https://img.shields.io/badge/DRC-0%20violations-brightgreen?style=flat-square)
![LVS](https://img.shields.io/badge/LVS-match-brightgreen?style=flat-square)
![verify](https://github.com/rpradeep1503-sudo/OS0281-VCO/actions/workflows/verify.yml/badge.svg?branch=main)
![license](https://img.shields.io/badge/license-CERN--OHL--W--2.0-lightgrey?style=flat-square)
![status](https://img.shields.io/badge/status-tapeout%20v0-orange?style=flat-square)

An open-source analog/mixed-signal test chip designed for the **NIELIT/SCL 1.2 µm
open-source silicon shuttle** (silicon number **OS0281**).

The chip is a five-stage **current-starved ring VCO** whose frequency is tuned by
`VCTRL`, followed by a **divide-by-16** counter and an output buffer. It is a
small IP-validation vehicle for tunable on-chip clock generation in a standard
SCL 1 mm × 1 mm pad frame.

| Item | Value |
|---|---|
| Silicon number | **OS0281** |
| Design | Current-starved ring VCO with divide-by-16 |
| Process | SCL C1D 1.2 µm CMOS |
| Die size | 1.00 mm × 1.00 mm |
| Package | 6-pin DIP, chip-on-board (CoB) |
| Supply | 5 V |
| VCO tuning range | **30.47 – 192.87 MHz** (pre-layout) |
| Buffered output (PAD3) | **1.90 – 12.05 MHz** (÷16) |
| Nominal output | **10.29 MHz** at `VCTRL = 3.0 V` |
| Top cell | `OS0281` |
| DRC | **0 violations** |
| LVS | **netlists match** |
| GDS MD5 | `39d8bfcb163c03555d271b9570c49f69` |

> All frequencies above are **pre-layout ngspice results**. No silicon has been
> measured yet. Post-layout/PEX values, when available, will be added to
> [`docs/03-simulation.md`](docs/03-simulation.md).

---

## Block diagram

![OS0281 block diagram](docs/images/architecture.svg)

Signal chain: `VCTRL` sets the bias current of the current-starved inverter
stages in a five-stage ring oscillator → the VCO output is divided by 16 using
four `DFCL11` flip-flops → an `INVR02` buffer drives `PAD3`.

## Layout

![Full die](docs/images/30-layout-full.png)
*OS0281 die, 1.00 mm × 1.00 mm.*

![Pad corner](docs/images/31-layout-pads.png)
*Silicon-number marking and SCL orientation logo.*

## Frequency vs tuning voltage

![Frequency sweep](docs/images/frequency_sweep.svg)

| VCTRL (V) | VCO (MHz) | PAD3, ÷16 (MHz) | Power (mW) |
|---:|---:|---:|---:|
| 1.5 | 30.47 | 1.90 | 2.42 |
| 2.0 | 92.49 | 5.78 | 5.17 |
| 2.5 | 140.07 | 8.75 | 7.42 |
| **3.0** | **164.67** | **10.29** | **9.24** |
| 3.5 | 177.80 | 11.11 | 10.83 |
| 4.0 | 185.16 | 11.57 | 11.92 |
| 4.5 | 189.67 | 11.85 | 12.59 |
| 5.0 | 192.87 | 12.05 | 13.05 |

Source: `vco.log` / `vco_baseline.log` (pre-layout). A second run, `vco_chk.log`,
gave slightly higher numbers; the baseline is the reported dataset.

---

## Repository layout

```text
OS0281-VCO/
├── README.md                  ← you are here
├── LICENSE                    ← CERN-OHL-W-2.0 notice
├── CITATION.cff
├── Makefile                   ← sim / plot / verify / release targets
├── .gitignore
├── docs/
│   ├── 01-architecture.md
│   ├── 02-schematic.md
│   ├── 03-simulation.md
│   ├── 04-layout.md
│   ├── 05-verification.md
│   ├── 06-tapeout.md
│   ├── 07-results.md
│   ├── 08-reproduction.md
│   ├── screenshot-guide.md    ← exact shots to capture
│   └── images/                ← figures + screenshots
├── hardware/
│   ├── schematic/             ← xschem / CDL / SPICE sources
│   ├── simulation/            ← testbenches + logs
│   └── layout/                ← Magic / KLayout sources + decks
├── gds/                       ← final GDSII + MD5
├── reports/                   ← DRC, LVS, audits
├── submission/                ← tape-out checklist + form notes
└── scripts/                   ← reproducible automation
```

## Documentation

| Document | What it covers |
|---|---|
| [01 Architecture](docs/01-architecture.md) | Circuit topology, stages, pad map |
| [02 Schematic](docs/02-schematic.md) | Hierarchy, devices, how to open |
| [03 Simulation](docs/03-simulation.md) | Testbench, frequency table, PEX plan |
| [04 Layout](docs/04-layout.md) | Floorplan, pad frame, marking, grid |
| [05 Verification](docs/05-verification.md) | DRC/LVS flow and evidence |
| [06 Tape-out](docs/06-tapeout.md) | Deliverables, naming, submission |
| [07 Results](docs/07-results.md) | Measurement plan and silicon data |
| [08 Reproduction](docs/08-reproduction.md) | End-to-end rebuild steps |
| [Screenshot guide](docs/screenshot-guide.md) | Every figure to capture |

## Quick start (Linux)

```bash
git clone https://github.com/rpradeep1503-sudo/OS0281-VCO.git
cd OS0281-VCO

# Point at the SCL PDK installed on your machine
export PDK_ROOT=/opt/pdks/SCL_1.2_µm_PDK/SCL_C1D_PDK_17092026/Analog_C1D/Open_Source_SCL_1.2micron_PDK/Open_Source_SCL_1.2micron_PDK/open_source_scl_c1d/open_pdks/scl_c1d
export T="$PDK_ROOT/libs.tech/klayout/tech"

make sim          # re-run the pre-layout sweep
make plot         # regenerate the frequency figure
make release      # MD5 + release manifest from the final GDS
```

## Design status

- [x] Schematic and pre-layout simulation
- [x] Full-custom layout on the SCL 1 mm pad frame
- [x] Silicon-number block merged, SCL logo kept clear
- [x] DRC clean (0 violations) and LVS match
- [x] Final GDS, DRC report, MD5 generated
- [ ] Signed submission form and portal upload
- [ ] Fabrication and silicon measurement

## License

Hardware sources are released under **CERN-OHL-W-2.0**. See [LICENSE](LICENSE).
Documentation and scripts are provided under the same terms unless stated
otherwise.

## Acknowledgements

- **NIELIT / SCL** for the open-source silicon shuttle and the SCL C1D PDK.
- The open-source EDA community: **Magic VLSI**, **KLayout**, **ngspice**, **xschem**.
