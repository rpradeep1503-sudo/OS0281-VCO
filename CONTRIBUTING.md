# Contributing

This is a tape-out archive, not an actively developed library, but issues and
corrections are welcome.

## Reporting a problem

Open an issue with:

- the file and line involved,
- the tool and version (Magic / KLayout / ngspice),
- the exact command,
- the relevant log excerpt.

## Pull requests

1. Keep the final GDS immutable. Propose changes as a new version
   (`..._v1.gds`) with regenerated DRC/LVS/MD5.
2. Do not commit signed submission forms or personal contact data.
3. Update the affected document and the README table together.
4. Run `make check` if the audit scripts are present.

## Data integrity

Frequencies in this repository come from `vco.log` / `vco_baseline.log`. If you
add a new simulation dataset, label it clearly and do not silently replace the
reported table.
