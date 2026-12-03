# FactorZoo: progress

Status: `-` not started · skip · learn · quick review · in progress · solid · confirmed · needs review
AI level: by hand · pair · delegate

| Topic | Status | AI level |
|---|---|---|
| 0.1 Environments | skip | pair |
| 0.2 Revise loop and tests | quick review | pair |
| 0.3 Git in small steps | learn | by hand |
| 0.4 Reading Julia errors | skip | pair |
| 1.1 Shape, frequency, timestamps | - | by hand |
| 1.2 Units and scale | - | by hand |
| 1.3 What a missing value means | - | by hand |
| 1.4 Suspicious values | - | by hand |
| 1.5 Identifiers and survivorship | - | by hand |
| 1.6 Audit the loader | - | by hand |
| 2.1 Why momentum | - | by hand |
| 2.2 Writing the spec | - | by hand |
| 2.3 Compounding and log returns | - | by hand |
| 2.4 Examples before code | - | by hand |
| 2.5 Implement for one series | - | by hand |
| 2.6 Test, then test the tests | - | by hand |
| 3.1 Reference implementations | - | by hand |
| 3.2 Mutation testing | - | by hand |
| 3.3 Simulated data | - | by hand |
| 3.4 Properties and invariants | - | by hand |
| 3.5 Audit an AI-written factor | - | by hand |
| 4.1 Matrices and TimeArrays | - | by hand |
| 4.2 One function, many shapes | - | by hand |
| 4.3 Performance basics | - | by hand |
| 4.4 Generating methods | - | by hand |
| 5.1 Timing and alignment | - | by hand |
| 5.2 Information coefficient | - | by hand |
| 5.3 Quantiles, spread, turnover | - | by hand |
| 5.4 Decay | - | by hand |
| 5.5 Significance, factor zoo | - | by hand |
| 5.6 Writing up a factor | - | by hand |
| Units 6–10 | - | by hand |

## Holes

- Revise: "struct changes need a restart" is outdated on Julia ≥ 1.12. Patched (shown by experiment).
- Stdlibs: "loaded when Julia starts" → available from any environment via `@stdlib` on `LOAD_PATH`. Patched.
- `.gitignore`: a directory pattern (`/examples/data/`) ignores everything inside it. Open.
- What to track: library vs research-environment Manifests; code vs data. Open (0.3).

## Recurring slips

None recorded yet.

## Open threads (max 3)

None yet.

## Project notes

- 2026-12-03: skeleton set up by the AI. The package has no factors yet. The
  examples environment has FactorZoo, Alphalytics, TimeSeries and XLSX;
  `examples/load_data.jl` loads the returns workbook (not yet reviewed).

## Session log

### 2026-12-03
Covered: setup only.
Project: skeleton, examples environment, loader, learning files.

### 2026-12-03 (placement)
Covered: Unit 0 placement (4 items).
Status: 0.1 - -> skip; 0.4 - -> skip; 0.2 - -> quick review; 0.3 - -> learn.
Holes: Revise struct redefinition (patched); stdlib availability (patched); gitignore directory patterns (open); what to track in git (open).
Project: none yet. Next: 0.3 by making the first commit (decide what is tracked and why), then Unit 1.
Note: student ran 1(a)/(b) before predicting; prompted to predict first for the rest.
