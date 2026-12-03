#!/usr/bin/env bash
# Local PDK paths. Copy to env.local.sh and edit for your machine.
# env.local.sh is git-ignored.

export PDK_ROOT="/opt/pdks/SCL_1.2_µm_PDK/SCL_C1D_PDK_17092026/Analog_C1D/Open_Source_SCL_1.2micron_PDK/Open_Source_SCL_1.2micron_PDK/open_source_scl_c1d/open_pdks/scl_c1d"
export T="$PDK_ROOT/libs.tech/klayout/tech"
export TECH_FILE="$PDK_ROOT/libs.tech/klayout/tech/scl_c1d.lyp"

# Optional: point at the working tree you copy artifacts from
export VCO_SRC="$HOME/projects/vco"
