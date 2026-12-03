# Tape-out form values (redacted template)

Copy these into the echiphub form. Replace the personal placeholders with your
own details; do not commit the completed signed PDF.

## Personal / project

| Field | Value |
|---|---|
| Focal name | `<YOUR NAME>` |
| Individual researcher / industry / academia | Individual Researcher |
| Organization | `<YOUR INSTITUTE>` |
| Designation | Student |
| Email | `<YOUR EMAIL>` |
| Contact | `<YOUR PHONE>` |
| Design name | Current-starved ring VCO with divide-by-16 |
| Silicon no. | OS0281 |
| Technology node | SCL 1.2 µm |
| ASIC type | Mixed Signal |
| Frequency | 10.3 MHz |

## Description

```text
INTRODUCTION: The chip is a current-starved ring voltage-controlled oscillator
(VCO) with a divide-by-16 output, implemented in the SCL C1D 1.2 um CMOS
process. The core is a five-stage ring oscillator whose delay is controlled by
VCTRL: VCTRL sets the bias current of the current-starved inverters, which
changes the oscillation frequency. An enable input (EN) turns the oscillator
on/off.

The oscillator output is fed through a chain of four DFCL11 flip-flops
configured as a divide-by-16 counter. The divided output is buffered by an
INVR02 inverter and driven onto PAD3. Pads: PAD1 = VCTRL, PAD2 = EN,
PAD3 = f_OSC/16, PAD4 = spare, VDD, VSS.

Pre-layout simulation gives a VCO tuning range of 30.5-192.9 MHz and a buffered
divide-by-16 output range of 1.90-12.05 MHz; the nominal output is 10.3 MHz at
VCTRL = 3.0 V.

WORKFLOW: Silicon number OS0281 -> schematic/CDL and pre-layout simulation ->
full-custom Magic/KLayout layout in the 1 mm x 1 mm SCL pad frame -> KLayout
DRC/LVS -> insert OS0281 marking and keep the SCL logo clear -> format checks
(top cell OS0281, origin 0,0, 0.005 um custom grid) -> package GDS + DRC report
+ MD5 + signed form -> upload to echiphub for NIELIT/SCL MPW and CoB.
```

Device application:

```text
Current-starved ring VCO with divide-by-16 for on-chip clock generation in
analog/mixed-signal ASICs. Nominal 10.3 MHz buffered output, 1.90-12.05 MHz
tuning range (VCO 30.5-192.9 MHz), 5 V, SCL 1.2 um CMOS.
```

## Physical design

| Item | Name | Version |
|---|---|---|
| Operating System | Ubuntu | 24.04.5 LTS (Noble Numbat) |
| Layout Tool | Magic VLSI | 8.3.50 |
| DRC Tool | KLayout | 0.30.5 |
| DRC Rule file | c1d_drc.drc | SCL C1D PDK 17092026 |

## Die

| Field | Value |
|---|---|
| Die width | 1 mm |
| Die height | 1 mm |
| X min | 0 |
| Y min | 0 |
| X max | 1000 |
| Y max | 1000 |
| Die size | 1 mm × 1 mm |
| Silicon block X | 90 µm |
| Silicon block Y | 130 µm |

> The portal's web label says **mm**, but the generated document says **µm**.
> The physical position is 90 µm / 130 µm. Make the signed document read
> `X: 90, Y: 130` under a µm label — not `0.09 / 0.13`.

GDS:

| Field | Value |
|---|---|
| File name | OS0281_VCO_03122026_v0.gds |
| Size | 214244 bytes |
| MD5 | 39d8bfcb163c03555d271b9570c49f69 |

## PDK

```text
SCL C1D 1.2 µm PDK, version 17092026
```

| PDK item | Reference | Used | Outside library |
|---|---|---|---|
| Standard cell library | core_c1d | Yes | None |
| IO library | io_c1d | Yes | None |

## Package

```text
Package: 6-pin DIP, chip-on-board (CoB).
Die: 1.00 x 1.00 mm, thickness 0.725 mm; pad opening 90 x 90 um.
Pin 1 = PAD4 (spare, not connected)
Pin 2 = VDD
Pin 3 = PAD1 (VCTRL, analog tuning input)
Pin 4 = PAD2 (EN, enable input)
Pin 5 = VSS
Pin 6 = PAD3 (buffered VCO/16 output)
Wire: 1.25 mil Al, maximum wire length 1.191 mm.
```

## Deliverables

Select **20 dies + 20 CoB packages**.

## Checklist

All **Yes**:

- GDSII database provided
- Silicon Number Block inserted
- Grid size 0.005 µm used for layout
- Top Cell Name is Silicon no.
- Final Chip Origin at (0, 0)
- DRC Report clean with latest released version
- Final DRC run reports included
