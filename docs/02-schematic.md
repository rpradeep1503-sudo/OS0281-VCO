# 02 — Schematic

## Hierarchy

```text
vco_top
├── vco_core
│   ├── 5 × current-starved inverter stage
│   └── enable / bias network
├── div16
│   └── 4 × DFCL11
├── INVR02                (output buffer)
└── pad frame
    ├── AIPAD00 / IPAD00  (analog / digital input pads)
    ├── OPAD04            (output pad)
    ├── PVDD01            (VDD pad)
    └── PVSS01            (VSS pad)
```

The exact device sizes live in the SPICE/CDL sources. Do not duplicate them in
prose — the netlist is the single source of truth.

## Source files

| File | Role |
|---|---|
| `hardware/schematic/vco.spice` | Top-level testbench / netlist |
| `hardware/schematic/dfcl11.spice` | D flip-flop model used by the divider |
| `hardware/schematic/opad04.spice` | Output pad model |
| `hardware/schematic/vco_core.cdl` | Extracted / hand-written core netlist |
| `hardware/schematic/OS0281.cdl` | Renamed-top CDL used for LVS |

> When you copy the files from the Linux working tree, keep the original names
> and add a short header comment with the source path and date.

## Opening the schematic (xschem)

```bash
cd hardware/schematic
xschem vco.spice
```

If the design is stored as `.sch` files instead of a flat SPICE netlist, open the
top `.sch` and use **Hierarchy → Show in new window** to inspect each block.

For a publication-quality schematic image:

1. Open the top schematic in xschem.
2. **View → Zoom full**.
3. Hide the grid and any testbench-only annotations.
4. **File → Save image as** → `docs/images/10-schematic-top.png`.
5. Repeat zoomed into the VCO core and the divider chain.

See [screenshot-guide.md](screenshot-guide.md) for the full shot list.

## Conventions used

- **Device names** follow the SCL library naming (`M…`, `X…`) so LVS can match.
- **No library cell is redefined** — the design instantiates SCL cells and adds
  only custom cells with unique names.
- **Top cell name is `OS0281`** in the final GDS. The schematic top may be
  `vco_top`; only the GDS top cell must match the silicon number.
- **Pin order** in the CDL matches the pad order used in LVS.

## What to document in this folder

- [ ] `vco.spice` and any included device models
- [ ] `.cdl` netlists used for LVS
- [ ] a `.png` export of the top schematic and each sub-block
- [ ] a short `README.md` noting the simulator and PDK version used

## Known caveat

The extracted layout netlist and the schematic netlist must use the **same top
cell name** for LVS. The final LVS run used `OS0281.cdl` with the top renamed to
`OS0281`; keep that file next to the schematic sources so the check is
reproducible.

## Figures

![VCO core schematic](images/11-schematic-vco.png)
*Five-stage current-starved ring VCO with VCTRL bias network.*
