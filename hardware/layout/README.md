# Layout sources

Put here:

- `vco_top.gds` — unmerged layout used for Magic extraction
- `OS0281_VCO_03122026_v0.gds` — final merged GDS (also kept in `/gds`)
- Magic `.mag` files
- `OS0281.cdl` if kept next to the layout
- helper scripts: `verify.sh`, `package_audit.rb`, `custom_grid_audit.rb`,
  `logo_overlap_check.rb`, `shift_marking.rb`, `snap_custom_grid.rb`

Do **not** commit backups (`*_prelogo.gds`, `*_presnap.gds`) or `pex_debug/`.

See [../../docs/04-layout.md](../../docs/04-layout.md).
