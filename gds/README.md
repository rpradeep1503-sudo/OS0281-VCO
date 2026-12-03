# Final GDSII

Place the submitted database here:

```text
OS0281_VCO_03122026_v0.gds      214244 bytes
OS0281_VCO_03122026_v0.gds.md5
```

## Verify

```bash
md5sum -c OS0281_VCO_03122026_v0.gds.md5
```

Expected:

```text
39d8bfcb163c03555d271b9570c49f69  OS0281_VCO_03122026_v0.gds
```

## Inspect

```bash
klayout OS0281_VCO_03122026_v0.gds -l "$T/scl_c1d.lyp"
```

- Top cell: `OS0281`
- Bounding box: (0,0) – (1000,1000) µm
- One top cell; the marking block is `OS0281_MARK`.

## Do not commit

- `*_prelogo.gds`, `*_presnap.gds` — intermediate backups
- `vco_top_final.gds` — merged file with marking glyphs; causes false DRC errors
- any GDS from a run whose DRC report is not the matching one
