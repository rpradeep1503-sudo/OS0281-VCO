#!/usr/bin/env python3
"""Parse ngspice RESULT lines and regenerate the frequency figure.

Usage:
    python3 scripts/plot_frequency.py hardware/simulation/vco.log

Reads lines like:
    RESULT vctrl=3 freq_MHz=164.674 power_mW=9.23808

Writes:
    hardware/simulation/frequency_sweep.csv
    docs/images/frequency_sweep.svg
"""

from __future__ import annotations

import csv
import re
import sys
from pathlib import Path

RESULT = re.compile(
    r"RESULT\s+vctrl=(?P<v>[0-9.]+)\s+freq_MHz=(?P<f>[0-9.]+)"
    r"(?:\s+power_mW=(?P<p>[0-9.]+))?"
)

ROOT = Path(__file__).resolve().parent.parent
OUT_SVG = ROOT / "docs" / "images" / "frequency_sweep.svg"


def parse(path: Path) -> list[dict[str, float]]:
    rows: list[dict[str, float]] = []
    for line in path.read_text(errors="replace").splitlines():
        m = RESULT.search(line)
        if not m:
            continue
        rows.append(
            {
                "vctrl": float(m.group("v")),
                "vco": float(m.group("f")),
                "out": float(m.group("f")) / 16.0,
                "power": float(m.group("p") or 0.0),
            }
        )
    dedup: dict[float, dict[str, float]] = {r["vctrl"]: r for r in rows}
    return [dedup[k] for k in sorted(dedup)]


def lin(v: float, v0: float, v1: float, p0: float, p1: float) -> float:
    return p0 + (v - v0) * (p1 - p0) / (v1 - v0)


def panel(rows, key, title, color, ymax, top, bottom, nominal):
    x0, x1 = 90.0, 810.0
    vmin = min(r["vctrl"] for r in rows)
    vmax = max(r["vctrl"] for r in rows)
    pts = [
        (lin(r["vctrl"], vmin, vmax, x0, x1),
         lin(r[key], 0.0, ymax, bottom, top),
         r)
        for r in rows
    ]

    grid_lines = []
    y_labels = []
    for i in range(5):
        y = lin(i, 0, 4, bottom, top)
        val = ymax * i / 4
        grid_lines.append(
            f'<line x1="{x0}" y1="{y:.1f}" x2="{x1}" y2="{y:.1f}"/>'
        )
        y_labels.append(
            f'<text x="80" y="{y + 4:.1f}" text-anchor="end">{val:g}</text>'
        )
    for x, _, _ in pts:
        grid_lines.append(
            f'<line x1="{x:.1f}" y1="{top}" x2="{x:.1f}" y2="{bottom}"/>'
        )

    x_labels = "".join(
        f'<text x="{x:.1f}" y="{bottom + 20:.0f}" text-anchor="middle">'
        f'{r["vctrl"]:g}</text>'
        for x, _, r in pts
    )
    poly = " ".join(f"{x:.1f},{y:.1f}" for x, y, _ in pts)
    dots = "".join(
        f'<circle cx="{x:.1f}" cy="{y:.1f}" r="4.5"/>' for x, y, _ in pts
    )

    marker = ""
    n = next((p for p in pts if abs(p[2]["vctrl"] - nominal) < 1e-9), None)
    if n:
        x, y, r = n
        marker = (
            f'<line x1="{x:.1f}" y1="{y:.1f}" x2="{x:.1f}" y2="{bottom}" '
            f'stroke="#f59e0b" stroke-width="1.6" stroke-dasharray="5 4"/>'
            f'<circle cx="{x:.1f}" cy="{y:.1f}" r="6" fill="none" '
            f'stroke="#f59e0b" stroke-width="2.5"/>'
            f'<text x="{x + 8:.1f}" y="{y - 7:.1f}" font-size="11" '
            f'fill="#b45309">{r[key]:.2f} MHz @ {nominal:.1f} V</text>'
        )

    return "\n".join(
        [
            f'<text x="90" y="{top - 18}" font-size="14" font-weight="700" '
            f'fill="{color}">{title}</text>',
            '<g stroke="#e2e8f0" stroke-width="1">' + "".join(grid_lines) + "</g>",
            f'<line x1="{x0}" y1="{bottom}" x2="{x1}" y2="{bottom}" '
            f'stroke="#334155" stroke-width="1.8"/>',
            f'<line x1="{x0}" y1="{top}" x2="{x0}" y2="{bottom}" '
            f'stroke="#334155" stroke-width="1.8"/>',
            '<g font-size="11" fill="#475569">' + "".join(y_labels) + "</g>",
            f'<polyline points="{poly}" fill="none" stroke="{color}" '
            f'stroke-width="3" stroke-linejoin="round" stroke-linecap="round"/>',
            f'<g fill="{color}" stroke="#ffffff" stroke-width="1.5">{dots}</g>',
            marker,
            '<g font-size="11" fill="#475569">' + x_labels + "</g>",
        ]
    )


def build_svg(rows: list[dict[str, float]]) -> str:
    vmax = max(r["vco"] for r in rows)
    ymax_vco = 50.0 * ((int(vmax) // 50) + 1)
    omax = max(r["out"] for r in rows)
    ymax_out = 4.0 * ((int(omax) // 4) + 1)

    p1 = panel(rows, "vco", "VCO frequency (before divider)", "#16a34a",
               ymax_vco, 80, 290, 3.0)
    p2 = panel(rows, "out", "Buffered \u00f716 output on PAD3", "#0284c7",
               ymax_out, 370, 580, 3.0)

    return f"""<svg xmlns="http://www.w3.org/2000/svg" width="960" height="640"
     viewBox="0 0 960 640" font-family="Segoe UI, Arial, sans-serif">
  <rect width="960" height="640" fill="#ffffff"/>
  <text x="40" y="30" font-size="19" font-weight="700" fill="#0f172a">
    OS0281 frequency vs tuning voltage (pre-layout)</text>
  {p1}
  {p2}
  <text x="26" y="185" font-size="12" fill="#334155"
        transform="rotate(-90 26 185)" text-anchor="middle">VCO frequency (MHz)</text>
  <text x="26" y="475" font-size="12" fill="#334155"
        transform="rotate(-90 26 475)" text-anchor="middle">Output frequency (MHz)</text>
  <text x="450" y="622" font-size="12" fill="#334155"
        text-anchor="middle">VCTRL (V)</text>
  <text x="40" y="636" font-size="10" fill="#64748b">
    Generated from ngspice RESULT lines, VDD = 5 V.</text>
</svg>
"""


def main() -> int:
    path = Path(sys.argv[1]) if len(sys.argv) > 1 else (
        ROOT / "hardware" / "simulation" / "vco.log"
    )
    if not path.exists():
        print(f"error: {path} not found", file=sys.stderr)
        return 1
    rows = parse(path)
    if not rows:
        print(f"error: no RESULT lines in {path}", file=sys.stderr)
        return 1

    csv_path = path.with_name("frequency_sweep.csv")
    with csv_path.open("w", newline="") as fh:
        w = csv.writer(fh)
        w.writerow(["vctrl_V", "vco_MHz", "out_MHz", "power_mW"])
        for r in rows:
            w.writerow([f"{r['vctrl']:g}", f"{r['vco']:.4f}",
                        f"{r['out']:.4f}", f"{r['power']:.5f}"])

    print(f"{'VCTRL':>6} {'VCO MHz':>10} {'/16 MHz':>10} {'mW':>8}")
    for r in rows:
        print(f"{r['vctrl']:6.1f} {r['vco']:10.3f} {r['out']:10.3f} "
              f"{r['power']:8.3f}")

    OUT_SVG.write_text(build_svg(rows), encoding="utf-8")
    print(f"\nwrote {csv_path}")
    print(f"wrote {OUT_SVG}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
