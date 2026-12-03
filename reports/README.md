# Reports

Evidence for the final GDS. Every report here must refer to
`OS0281_VCO_03122026_v0.gds`.

| File | Contents |
|---|---|
| `OS0281_VCO_03122026_v0_drc.txt` | KLayout DRC text report, **0 violations** |
| `OS0281_VCO_03122026_v0_drc.lyrdb` | KLayout DRC result database |
| `OS0281_VCO_03122026_v0_lvs.log` | LVS log, **Netlists match** |
| `OS0281_VCO_03122026_v0.gds.md5` | checksum |

## Regenerate

```bash
source scripts/env.local.sh

klayout -b -r "$T/drc/c1d_drc.drc" \
  -rd input=gds/OS0281_VCO_03122026_v0.gds \
  -rd report=reports/OS0281_VCO_03122026_v0_drc.lyrdb

klayout -b -r "$T/lvs/c1d_lvs.drc" \
  -rd input=gds/OS0281_VCO_03122026_v0.gds \
  -rd schematic=hardware/schematic/OS0281.cdl \
  -rd report=reports/lvs.lyrdb
```

Quick pass/fail:

```bash
grep -iE "0 +violations|PASS" reports/*_drc.txt
grep -i "Netlists match" reports/*_lvs.log
```
