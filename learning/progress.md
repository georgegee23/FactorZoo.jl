# FactorZoo: progress

Status: `-` not started · skip · learn · quick review · in progress · solid · confirmed · needs review
AI level: by hand · pair · delegate

| Topic | Status | AI level |
|---|---|---|
| 0.1 Environments | skip | pair |
| 0.2 Revise loop and tests | solid | pair |
| 0.3 Git in small steps | solid | pair |
| 0.4 Reading Julia errors | skip | pair |
| 1.1 Shape, frequency, timestamps | - | by hand |
| 1.2 Units and scale | - | by hand |
| 1.3 What a missing value means | in progress | by hand |
| 1.4 Suspicious values | - | by hand |
| 1.5 Identifiers and survivorship | - | by hand |
| 1.6 Audit the loader | - | by hand |
| 2.1 Why momentum | - | by hand |
| 2.2 Writing the spec | - | by hand |
| 2.3 Compounding and log returns | - | by hand |
| 2.4 Examples before code | - | by hand |
| 2.5 Implement for one series | - | by hand |
| 2.6 Test, then test the tests | in progress | by hand |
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
- `.gitignore`: a directory pattern (`/examples/data/`) ignores everything inside it. Patched (saw it with `git status --ignored -u`).
- What to track: library vs research-environment Manifests; code vs data; tracking ≠ publishing. Patched (student edited .gitignore and made the first commit, a5ff71b).
- Git areas: thought `git add` "pushes"; working folder → staging → history → remote. Patched (predicted staged-vs-modified correctly).
- `Pkg.test`: predicted it stops at the first failure; each `@test` records the error and the run continues. Patched (saw 5 errors).
- `NaN` vs `missing`: value of `Float64` vs its own type; `isnan(missing)` is `missing`, so `||` order matters (`ismissing` first). Patched.
- Dispatch looks at the container's type, not its contents: `Union{Missing,Float64}[0.1, 0.2]` is rejected by `AbstractVector{Float64}`; `<:` and invariance. Patched.
- Predicate vs value: first wrote `ismissing(v) || isnan(v)` on the whole vector, then `.||` (which doesn't short-circuit per element). Patched: `isgap(x)` on one element.
- Exports: an internal name needs `FactorZoo.f` or `using FactorZoo: f`; doctests see only exports. Patched.
- Dependencies: added Missings.jl thinking it was needed for `missing`. Patched (removed with `Pkg.rm`).
- Test redundancy: said only `Float64[]` catches a missing guard; three all-gap tests did too. Patched (planted the bug, 5 errors as predicted).

## Recurring slips

- Read the name in an error message letter by letter (`FactorsZoo` typo; "load_data.jl worked" taken to mean FactorZoo was loaded). Seen once; watch.

## Open threads (max 3)

1. Runs of `0.0` returns: vendor-filled weeks or genuinely no trading? Returns alone can't tell; needs volume or prices. (Unit 1.3/1.4)
2. `returns_to_index` after finding no interior `NaN`s in the data: is the interior-gap rule still needed? Still open: invalidate the whole series or only after the gap; strict `Float64` signature.
3. `NaN` mixes "data missing" with "computation undefined" (zero volatility → 0/0). `count_interior_gaps` on a factor's output would count those. (Unit 6)

Parked for 1.4: is the max of exactly 300 a vendor cap, and is the min near −100 a cap or the natural limit?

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

### 2026-12-03 (git)
Covered: 0.3 git — tracking vs publishing, .gitignore rules, staging vs committing.
Status: 0.3 learn -> solid; 0.2 quick review -> solid.
Holes: gitignore directory patterns (patched); git add ≠ push (patched).
Project: first commit a5ff71b by the student (examples Manifest tracked, data ignored). Next: Unit 1 placement, then explore the data.
Open threads: none.
Next: Unit 1. Cold check on git staging next session.

### 2026-12-09 (count_interior_gaps)
Covered: first function through the whole loop. Spec (interior gaps only; `NaN` and `missing` both count; all-gap and empty give 0), examples as tests first, implementation, planted bug, break-it cases, real data. Also: `NaN` vs `missing`, dispatch and `<:`, predicates, `||` order, exports, doctests, environments (`--project=examples`), dependency hygiene.
Status: 1.3 - -> in progress; 2.6 - -> in progress (practised on a helper, not yet on a factor).
Holes: Pkg.test behaviour, NaN vs missing, container-type dispatch, predicate vs value, exports, Missings dependency, test redundancy (all patched).
Project: `count_interior_gaps` in `src/utils.jl`: internal (not exported), `RealVec` signature (lenient, because it is a diagnostic), local `isgap`, guard for no valid values, counts on a view. 15 tests in `test/test_utils.jl`, all green; removing the guard gave 5 errors as predicted.
Real data: predicted ~150 stocks with interior gaps, worst ~30. Result: 0. Verified the pipeline by planting one interior `NaN` in a copied column (gave 1), so every `NaN` in the data is leading or trailing.
Decisions: diagnostics are lenient about input types, computations are strict; missing data becomes `NaN` once, at load.
Next: student commits the green state. Next session opens with open thread 2 (`returns_to_index` spec). Cold check: what does `f(x::AbstractVector{Float64})` do with `Union{Missing,Float64}[0.1, 0.2]`, and why?
