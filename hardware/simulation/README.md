# Simulation

Put here:

- `vco.spice` — sweep testbench
- `vco.log`, `vco_baseline.log`, `vco_chk.log` — raw ngspice logs
- `vco_div.log` — divider check
- extracted / PEX netlists when available

Reproduce:

```bash
ngspice -b vco.spice | tee vco.log
python3 ../../scripts/plot_frequency.py vco.log
```

See [../../docs/03-simulation.md](../../docs/03-simulation.md).
