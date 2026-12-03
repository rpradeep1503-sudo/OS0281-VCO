# 09 — Lessons learned

## What worked
- Keeping the unmerged `vco_top.gds` for Magic work; the merged file produced 73 false DRC errors.
- Re-running DRC and LVS after every structural change instead of only at the end.
- Auditing the silicon-number/SCL-logo overlap and custom-grid snapping separately from the SCL cells.

## What was difficult
- SCL cells use a 1 nm database unit while custom geometry requires 0.005 µm; rescaling the whole GDS would corrupt the library, so only one custom metal1 edge was snapped.
- The web form labels the silicon-block position in mm while the generated document prints µm, so the field read 0.09/0.13 instead of 90/130.
- xschem could not resolve `pmos4_p_c1d` / `nmos4_n_c1d` until the PDK symbols were copied next to the schematic.

## What I would do differently
- Run PEX earlier rather than treating it as optional.
- Automate packaging (collect, checksum, tag) from day one.
- Keep a decision log during the tape-out instead of reconstructing it afterward.
