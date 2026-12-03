# 08 — Reproduction

End-to-end rebuild of OS0281, from schematic to a checksum-verified GDS.

## 0. Prerequisites

| Tool | Version used |
|---|---|
| Ubuntu | 24.04.5 LTS |
| Magic VLSI | 8.3.50 |
| KLayout | 0.30.5 |
| ngspice | 45 |
| xschem | any recent |
| SCL C1D PDK | 17092026 |

Set the environment once per shell:

```bash
export PDK_ROOT=/opt/pdks/SCL_1.2_µm_PDK/SCL_C1D_PDK_17092026/Analog_C1D/Open_Source_SCL_1.2micron_PDK/Open_Source_SCL_1.2micron_PDK/open_source_scl_c1d/open_pdks/scl_c1d
export T="$PDK_ROOT/libs.tech/klayout/tech"
```

Or copy `scripts/env.example.sh` to `scripts/env.local.sh` (git-ignored) and
`source` it.

## 1. Get the silicon number

1. Request OS0281 through the echiphub dashboard.
2. Download the issued `OS0281.gds` marking block.
3. Do not modify its geometry.

## 2. Schematic

```bash
cd hardware/schematic
xschem vco.spice
```

- Build the 5-stage current-starved ring VCO.
- Connect `VCTRL` and `EN`.
- Add four `DFCL11` stages as a ÷16 chain.
- Add `INVR02` on the output.
- Instantiate the SCL pad frame.

## 3. Pre-layout simulation

```bash
cd ../simulation
ngspice -b vco.spice | tee vco.log
```

Check for the `RESULT vctrl=…` lines. Expected at 3.0 V: **164.67 MHz**.

Regenerate the figure:

```bash
python3 ../../scripts/plot_frequency.py vco.log
```

## 4. Layout

```bash
cd ../layout
magic -T "$PDK_ROOT/libs.tech/magic/scl_c1d.tech" vco_top
```

- Place the pad frame at the origin.
- Place the VCO core, divider, and buffer inside the frame.
- Route power and signals on metal1/metal2.
- Keep custom geometry on the **0.005 µm** grid.
- Insert the marking block; keep the SCL logo visible.
- Name the final top cell **`OS0281`**.

## 5. Merge and export

- Merge the marking block into the layout (or reference it and rename the cell to
  `OS0281_MARK` if the top cell must be `OS0281`).
- Export **unmerged** `vco_top.gds` for Magic extraction.
- Export the final `OS0281_VCO_03122026_v0.gds`.

## 6. Verify

```bash
# DRC (KLayout)
klayout -b -r "$T/drc/c1d_drc.drc" \
  -rd input=OS0281_VCO_03122026_v0.gds \
  -rd report=OS0281_VCO_03122026_v0_drc.lyrdb

# LVS (KLayout)
klayout -b -r "$T/lvs/c1d_lvs.drc" \
  -rd input=OS0281_VCO_03122026_v0.gds \
  -rd schematic=OS0281.cdl \
  -rd report=lvs.lyrdb

# audits
klayout -b -r scripts/custom_grid_audit.rb
klayout -b -r scripts/logo_overlap_check.rb
```

Acceptance:

- DRC report: 0 violations
- LVS log: `Netlists match`
- Custom grid: 0 off-grid points
- Marking/logo overlap: 0

## 7. Package

```bash
make release
```

This:

1. checks the GDS exists,
2. runs `md5sum`,
3. writes `gds/OS0281_VCO_03122026_v0.gds.md5`,
4. copies the DRC report and MD5 into `release/`.

## 8. Submit

Follow [06 — Tape-out](06-tapeout.md). Upload the four files and keep the
receipt.

## 9. Archive

Tag the exact submitted state:

```bash
git tag -a tapeout-v0 -m "OS0281 tape-out submission v0"
git push origin main --tags
```

Attach the signed form and receipt to a **private** archive, not the public repo.
