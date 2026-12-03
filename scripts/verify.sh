#!/bin/bash
GDS=${1:?usage: ./verify.sh file.gds [topcell] [schematic.cdl]}
TOP=${2:-vco_top}
SCHEM=${3:-$PWD/vco_top.cdl}
BASE=$(basename "$GDS" .gds)
klayout -b -r "$T/drc/c1d_drc.drc" \
  -rd input="$PWD/$GDS" -rd top_cell="$TOP" \
  -rd report1="$PWD/${BASE}_drc.lyrdb" 2>&1 | tee "${BASE}_drc.log"
N=$(grep -c "<item>" "${BASE}_drc.lyrdb" || true)
echo "DRC items: ${N:-0}"
klayout -b -r "$T/lvs/lvs_os_scl_c1d.lvs" \
  -rd input="$PWD/$GDS" -rd top_cell="$TOP" \
  -rd schematic1="$SCHEM" \
  -rd report="$PWD/${BASE}.lvsdb" \
  -rd target_netlist1="$PWD/${BASE}_ext.cir" 2>&1 | tee "${BASE}_lvs.log"
grep -i "Netlists match" "${BASE}_lvs.log" || echo "LVS: not matched - inspect ${BASE}.lvsdb"
