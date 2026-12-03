.PHONY: help sim plot collect check release clean

SHELL := /bin/bash
GDS   := gds/OS0281_VCO_03122026_v0.gds
DRC   := reports/OS0281_VCO_03122026_v0_drc.txt
SIMLOG:= hardware/simulation/vco.log

help:
	@echo "OS0281 — available targets"
	@echo "  make sim      run the pre-layout ngspice sweep"
	@echo "  make plot     regenerate frequency CSV + SVG"
	@echo "  make collect  copy artifacts from ~/projects/vco"
	@echo "  make check    run grid / overlap / pad audits"
	@echo "  make release  checksum + release folder"
	@echo "  make clean    remove scratch files"

sim:
	cd hardware/simulation && ngspice -b vco.spice | tee vco.log

plot:
	python3 scripts/plot_frequency.py $(SIMLOG)

collect:
	./scripts/collect_artifacts.sh "$${VCO_SRC:-$$HOME/projects/vco}"

check:
	klayout -b -r scripts/custom_grid_audit.rb
	klayout -b -r scripts/logo_overlap_check.rb
	klayout -b -r scripts/package_audit.rb

release:
	./scripts/make_release.sh "$(GDS)"

clean:
	rm -f hardware/simulation/*.raw hardware/simulation/*.csv
	rm -rf release
