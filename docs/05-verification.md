# 05 — Verification

## Results

| Check | Tool | Result | Evidence |
|---|---|---|---|
| DRC | KLayout 0.30.5 + SCL `c1d_drc.drc` | **0 violations** | `reports/OS0281_VCO_03122026_v0_drc.txt` |
| LVS | KLayout + `OS0281.cdl` | **Netlists match** | `reports/OS0281_VCO_03122026_v0_lvs.log` |
| Custom grid | KLayout audit | **0 off-grid points** | console log |
| Pad openings | KLayout audit | 6 × 90 × 90 µm, `dist=0.00` | console log |
| Marking/logo overlap | KLayout audit | **0** | console log |

## DRC

Deck:

```text
$T/drc/c1d_drc.drc
```

Run:

```bash
export PDK_ROOT=/opt/pdks/SCL_1.2_µm_PDK/SCL_C1D_PDK_17092026/Analog_C1D/Open_Source_SCL_1.2micron_PDK/Open_Source_SCL_1.2micron_PDK/open_source_scl_c1d/open_pdks/scl_c1d
export T="$PDK_ROOT/libs.tech/klayout/tech"

klayout -b -r "$T/drc/c1d_drc.drc" \
  -rd input=OS0281_VCO_03122026_v0.gds \
  -rd report=OS0281_VCO_03122026_v0_drc.lyrdb
```

The shipped report is the text export of the `lyrdb` and ends with **PASS** and
**0 violations**. The final run was made after the top-cell rename, the marking
move, and the 1 nm metal1 edge snap.

## LVS

```bash
klayout -b -r "$T/lvs/c1d_lvs.drc" \
  -rd input=OS0281_VCO_03122026_v0.gds \
  -rd schematic=OS0281.cdl \
  -rd report=lvs.lyrdb
```

Expected line in the log:

```text
Netlists match.
```

`OS0281.cdl` is the schematic netlist with its top cell renamed to `OS0281` so it
matches the GDS top cell. Keep this file with the sources — without it the LVS is
not reproducible.

## Grid and assembly audits

```bash
klayout -b -r scripts/custom_grid_audit.rb
klayout -b -r scripts/logo_overlap_check.rb
klayout -b -r scripts/package_audit.rb
```

Expected:

```text
OS0281: off-grid points = 0
TOTAL overlap area = 0
```

## Magic "Illegal overlap" boxes

Magic reported 10 unique `Illegal overlap` boxes. All ten are inside the
**SCL pad-cell artwork** (a bare metal1 × metal2 overlap in the supplied pad
stack), not in the signal path. This is a DRC-deck/library artifact, not a
design defect; the KLayout deck — the one SCL requires for submission — is clean.
No layout change was made for this.

## Reproducing the signed-off state

1. Start from the **unmerged** `vco_top.gds`, not `vco_top_final.gds`
   (the marking glyphs in the merged file cause 73 false errors).
2. Insert the silicon-number block.
3. Run the three audits above.
4. Run DRC and LVS.
5. Record MD5 of the final GDS.

`scripts/verify.sh` wraps steps 4–5 if you copy the original helper scripts into
`scripts/`.

## Evidence to keep

- `reports/*_drc.txt` — final DRC report (0)
- `reports/*_drc.lyrdb` — result database
- `reports/*_lvs.log` — LVS log
- `reports/*_grid.log`, `*_overlap.log` — audit output
- `gds/*.gds.md5` — checksum
