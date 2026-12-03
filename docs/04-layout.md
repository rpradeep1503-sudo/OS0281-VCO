# 04 — Layout

## Overview

| Item | Value |
|---|---|
| Die size | 1000 µm × 1000 µm |
| Origin | bottom-left at (0, 0) |
| Top-right | (1000, 1000) µm, even |
| Top cell | `OS0281` |
| Pad frame | SCL standard 1 mm, 6 pads |
| Pad opening | 90 µm × 90 µm |
| Database unit | 1 nm (SCL-supplied cells) |
| Custom geometry grid | 0.005 µm |
| Metal stack | SCL C1D (metal1 / metal2) |

![Block diagram](images/architecture.svg)

## Floorplan

```text
(0,1000)                                        (1000,1000)
   ┌──────────────────────────────────────────────┐
   │  pad ring (SCL standard frame)               │
   │                                              │
   │        ┌───────────────┐                     │
   │        │   vco_core    │      ┌───────────┐  │
   │        │ 5-stage ring  │─────▶│  div16    │  │
   │        └───────────────┘      │ 4×DFCL11  │  │
   │                               └─────┬─────┘  │
   │                                     ▼        │
   │                              ┌───────────┐   │
   │                              │  INVR02   │──▶ PAD3
   │                              └───────────┘   │
   │  OS0281_MARK                                 │
   │  (90,130)–(150,400)                          │
   │                                              │
   │  SCL logo (95,60)–(145,125)                  │
   └──────────────────────────────────────────────┘
(0,0)                                           (1000,0)
```

The marking block sits above the SCL orientation logo with **zero overlap** on
every layer. The block was moved from y = 90–360 to y = 130–400 to clear the
logo; this is a placement-only change, the marking geometry is untouched.

## Silicon-number block

| Property | Value |
|---|---|
| Cell | `OS0281_MARK` (renamed from the supplied `OS0281`) |
| Placed lower-left | **(90, 130) µm** |
| Placed bbox | (90,130) – (150,400) µm |
| Placement origin (disp) | (150, 130) µm |
| Geometry | unchanged from the SCL-issued block |
| Logo bbox | (95,60) – (145,125) µm |
| Marking/logo overlap | **0** |

> **Why rename?** The SCL-issued block is itself named `OS0281`, which collides
> with the mandatory top-cell name `OS0281`. The block cell was renamed to
> `OS0281_MARK` so the GDS can have exactly one top cell named `OS0281`. The
> polygon data is identical. Keep the coordinator's confirmation of this
> approach with the submission records.

## Grid policy

- SCL-supplied cells (pad frame, marking block) are shipped at **1 nm** database
  unit and contain off-grid vertices. They are used **as received**.
- **All custom design geometry** (`vco_core`, top-level routing) is on the
  **0.005 µm** grid.
- Do **not** rescale the whole GDS to 5 nm. That would corrupt the SCL library
  cells. The procedure's 0.005 µm rule is applied to custom geometry.
- One metal1 edge was snapped from `x = 785.801` to `x = 785.800` µm; after that
  the custom cells report **0 off-grid points**.

Audit scripts:

```bash
klayout -b -r scripts/custom_grid_audit.rb        # custom cells: 0 off-grid
klayout -b -r scripts/logo_overlap_check.rb       # marking/logo overlap: 0
```

## Pad coordinates

| Pad | Signal | Opening centre (µm) | Opening |
|---|---|---|---|
| PAD1 | VCTRL | standard SCL 1 mm frame | 90 × 90 µm |
| PAD2 | EN | standard SCL 1 mm frame | 90 × 90 µm |
| PAD3 | f_OSC/16 | standard SCL 1 mm frame | 90 × 90 µm |
| PAD4 | spare | standard SCL 1 mm frame | 90 × 90 µm |
| VDD | 5 V | standard SCL 1 mm frame | 90 × 90 µm |
| VSS | GND | standard SCL 1 mm frame | 90 × 90 µm |

The six openings were checked against the SCL 6-pin bonding diagram:
all six are exactly **90 × 90 µm** at the standard coordinates (`dist = 0.00`).

## Layers

Use the SCL layer properties file:

```bash
klayout OS0281_VCO_03122026_v0.gds -l "$T/scl_c1d.lyp"
```

Key layers to inspect: `nwell`, `active`, `poly`, `contact`, `metal1`,
`via1`, `metal2`, `passivation`, `pad`.

## Screenshots to capture

| Shot | Command / view |
|---|---|
| Full die | KLayout, **View → Zoom Fit** |
| Pad ring + marking | zoom (60,50)–(220,430) µm |
| VCO core | zoom on the ring oscillator |
| Divider chain | zoom on the four DFCL11 |
| Output buffer + PAD3 | zoom on INVR02 and pad |
| Layer stack | toggle metal1/metal2/poly |

Store as `docs/images/30-layout-full.png`, `31-layout-pads.png`,
`32-layout-vco.png`, `33-layout-divider.png`.
