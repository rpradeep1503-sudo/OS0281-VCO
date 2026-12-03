# 06 — Tape-out

## Deliverables

The SCL procedure requires four items, uploaded through the echiphub portal:

| # | Deliverable | File |
|---|---|---|
| 1 | Final GDSII | `OS0281_VCO_03122026_v0.gds` |
| 2 | Signed Design Tapeout Submission Form | `Tapeout_Submission_OS0281_signed.pdf` |
| 3 | DRC report | `OS0281_VCO_03122026_v0_drc.txt` |
| 4 | GDS MD5 checksum report | `OS0281_VCO_03122026_v0.gds.md5` |

## Naming convention

```text
Silicon no._Design Name_Date_Version of design.gds
OS0281_VCO_03122026_v0.gds
```

- `OS0281` — silicon number, uppercase
- `VCO` — design name
- `03122026` — date, `ddmmyyyy`
- `v0` — design version
- Top cell must be **exactly** `OS0281` (case sensitive)

## Final GDS facts

| Property | Value |
|---|---|
| File | `OS0281_VCO_03122026_v0.gds` |
| Size | 214244 bytes |
| MD5 | `39d8bfcb163c03555d271b9570c49f69` |
| Top cell | `OS0281` |
| Bounding box | (0,0) – (1000,1000) µm |
| Units | 1 nm database unit |
| DRC | 0 violations |
| LVS | match |

Verify the checksum:

```bash
cd gds
md5sum -c OS0281_VCO_03122026_v0.gds.md5
```

## Form values

> Replace personal details with your own. Do not publish your phone number in a
> public repository — keep the signed PDF out of the public repo (see below).

| Field | Value |
|---|---|
| Design name | Current-starved ring VCO with divide-by-16 |
| Silicon no. | OS0281 |
| Technology | SCL 1.2 µm |
| ASIC type | Mixed Signal |
| Frequency | 10.3 MHz (nominal ÷16 output) |
| Die | 1000 × 1000 µm |
| X min / Y min | 0 / 0 |
| X max / Y max | 1000 / 1000 |
| Silicon block lower-left | **X = 90 µm, Y = 130 µm** |
| GDS size | 214244 bytes |
| GDS MD5 | `39d8bfcb163c03555d271b9570c49f69` |
| PDK | SCL C1D 1.2 µm, version 17092026 |
| Libraries | `core_c1d` (Yes), `io_c1d` (Yes), outside = None |
| Deliverables | 20 dies + 20 CoB packages |

**Unit trap:** the web form labels the block coordinates in **mm** but the
generated DOCX labels them in **µm**. The physical position is 90 µm / 130 µm, so
the signed form must read **X: 90, Y: 130 µm**. Do not leave `0.09 / 0.13` in a
document whose field says µm.

## Signed form checklist

- [ ] All fields match the table above
- [ ] `X min = 0`, `Y min = 0` are actually printed (not blank)
- [ ] Silicon block reads 90 / 130 µm
- [ ] Signature and date present
- [ ] Exported to PDF
- [ ] PDF file name does not contain spaces

## Privacy

The signed form contains your name, email, phone and signature. **Do not commit
the signed PDF to a public repository.** Keep it in a private folder or attach it
only to the portal. This repository ships a redacted template
(`submission/form-values.md`) instead.

## Portal upload

1. Log in to echiphub.
2. Open the tape-out submission page for **OS0281**.
3. Select **OS0281 — Current-starved ring VCO with divide-by-16**.
4. Upload the four files in the order shown above.
5. Confirm the MD5 shown by the portal matches
   `39d8bfcb163c03555d271b9570c49f69`.
6. Submit and save the acknowledgement/receipt.

## After submission

- Keep the uploaded files and receipt together under `submission/` (private).
- If NIELIT requests a revision, bump the version (`v1`) and regenerate **all**
  four deliverables — never mix an old report with a new GDS.
