# Progress: FactorZoo.jl

Sessions since last Mentor review: 3 (placement, git, count_interior_gaps; setup and the 2026-12-11 migration not counted)

## Scoreboard
- Cold questions passed: 0/0 (none asked yet; placement probes are logged under Rolled Summary)
- Predictions right: counted from 2026-12-11. Known misses before then: `Pkg.test` stops at the first failure; ~150 stocks with interior gaps (actual 0); "only `Float64[]` catches a missing guard".
- Review drills caught: 0/0

## Topics

Status terms (from the skill): in progress · solid · confirmed · needs review. Statuses marked *old* were given under the earlier, looser definitions and need a cold question before they count.

| Topic | Status (Date) | AI Level | Route | Next Decay Check | Probes Used (angles only) |
|---|---|---|---|---|---|
| 0.1 Environments | solid *old*, placement (2026-12-03) | Pair | Spec | cold Q due | which environment `using` resolves from; stdlib availability |
| 0.2 Revise loop and tests | solid *old* (2026-12-03) | Pair | Spec | cold Q due | Revise and struct redefinition |
| 0.3 Git in small steps | solid *old* (2026-12-03) | Pair | Spec | cold Q due | gitignore directory pattern; what to track; staged vs modified |
| 0.4 Reading Julia errors | solid *old*, placement (2026-12-03) | Pair | Spec | cold Q due | placement probe (angle not recorded) |
| 1.1 Shape, frequency, timestamps | - | By hand | - | - | - |
| 1.2 Units and scale | - | By hand | - | - | - |
| 1.3 What a missing value means | in progress (2026-12-09) | By hand | Build | - | - |
| 1.4 Suspicious values | - | By hand | - | - | - |
| 1.5 Identifiers and survivorship | - | By hand | - | - | - |
| 1.6 Audit the loader | - | By hand | - | - | - |
| 2.1 Why momentum | - | By hand | - | - | - |
| 2.2 Writing the spec | - | By hand | - | - | - |
| 2.3 Compounding and log returns | - | By hand | - | - | - |
| 2.4 Examples before code | - | By hand | - | - | - |
| 2.5 Implement for one series | - | By hand | - | - | - |
| 2.6 Test, then test the tests | in progress (2026-12-09) | By hand | Build | - | - |
| 3.1 Reference implementations | - | By hand | - | - | - |
| 3.2 Mutation testing | - | By hand | - | - | - |
| 3.3 Simulated data | - | By hand | - | - | - |
| 3.4 Properties and invariants | - | By hand | - | - | - |
| 3.5 Audit an AI-written factor | - | By hand | - | - | - |
| 4.1 Matrices and TimeArrays | - | By hand | - | - | - |
| 4.2 One function, many shapes | - | By hand | - | - | - |
| 4.3 Performance basics | - | By hand | - | - | - |
| 4.4 Generating methods | - | By hand | - | - | - |
| 5.1 Timing and alignment | - | By hand | - | - | - |
| 5.2 Information coefficient | - | By hand | - | - | - |
| 5.3 Quantiles, spread, turnover | - | By hand | - | - | - |
| 5.4 Decay | - | By hand | - | - | - |
| 5.5 Significance, factor zoo | - | By hand | - | - | - |
| 5.6 Writing up a factor | - | By hand | - | - | - |
| Units 6–10 | - | By hand | - | - | - |

Routes for topics not yet started are set once the core ideas are nominated (Phase 0 step 3, not done yet).

## Open Holes
- None open. Patched holes are listed under Rolled Summary.

## Open Debts (Max 3)
- `examples/load_data.jl`: AI-built Core piece, reclassified when the loader rule changed. It turns empty cells into `NaN` and errors on non-numeric cells. Steps 2, 3, 5 pending (audit in 1.6). Real-data results that pass through it are provisional until repaid. (opened 2026-12-11)

## Open Deep-Dive Threads (Max 3)
- Runs of `0.0` returns: vendor-filled weeks or genuinely no trading? Returns alone can't tell; needs volume or prices. (Unit 1.3/1.4) (opened 2026-12-09)
- `returns_to_index` after finding no interior `NaN`s in the data: is the interior-gap rule still needed? Still open: invalidate the whole series or only after the gap; strict `Float64` signature. (opened 2026-12-09)
- `NaN` mixes "data missing" with "computation undefined" (zero volatility gives 0/0); `count_interior_gaps` on a factor's output would count those. (Unit 6) (opened 2026-12-09)

## Next Step
- Before more real data: fix the doctest blank line (`src/utils.jl:13`, CI docs job red); start `learning/decisions.md` (learner writes); nominate core ideas (Phase 0 step 3).
- Piece: learner chooses between the loader audit (1.6, repays the debt) and the `returns_to_index` spec (thread 2).
- Planned cold question: what does `f(x::AbstractVector{Float64})` do with `Union{Missing,Float64}[0.1, 0.2]`, and why? (topic 1.3)
- Mode: ask at startup (Sprint or Full).

## Recent Sessions (Keep Last 5)
- **2026-12-03** | Piece: Unit 0 placement | Cold Q: n/a (4 placement probes) | Max hint: not recorded | Predictions: not counted | Note: 0.1 and 0.4 skipped; holes on Revise structs and stdlibs patched by experiment; ran two probes before predicting.
- **2026-12-03** | Piece: first commit (0.3 git) | Cold Q: n/a | Max hint: not recorded | Predictions: not counted | Note: decided what to track (examples Manifest yes, vendor data no) and made commit a5ff71b.
- **2026-12-09** | Piece: `count_interior_gaps` | Cold Q: not asked (planned git-staging check skipped) | Max hint: L3 (syntax lines for assignment and for flipping a predicate) | Predictions: not counted | Note: full loop; real data gave 0 interior gaps against a guess of ~150, and a planted `NaN` confirmed the pipeline sees gaps.
- **2026-12-11** | Piece: migration to the lindy-tutor-mentor skill | Cold Q: n/a | Max hint: none | Predictions: n/a | Note: progress.md moved to the new template; `learning/analysis-rules.md` copied; loader logged as debt.

## Rolled Summary (Older Sessions)
- **2026-12-03 setup:** skeleton, examples environment (FactorZoo, Alphalytics, TimeSeries, XLSX) and loader built by the AI.
- **2026-12-09 detail:** `count_interior_gaps` in `src/utils.jl` is internal, has a lenient `RealVec` signature (it is a diagnostic), a local `isgap`, a guard for no valid values, and counts on a view. 15 tests in `test/test_utils.jl`; removing the guard gave 5 errors, as predicted. Commit b5d8936, pushed to GitHub; tests green on Julia 1.10, 1 and pre-release; docs job red on the doctest.
- **Decisions to move into `learning/decisions.md` (learner writes):** convert percent returns to decimals once, at load; missing data becomes `NaN` once, at load; diagnostics accept lenient input types, computations are strict. Also log the 2026-12-09 interior-gap count as a profiling pass.
- **Patched holes:** Revise struct redefinition; stdlib availability; gitignore directory patterns; what to track; `git add` is not a push; `Pkg.test` keeps going after an error; `NaN` vs `missing` and `||` order; dispatch looks at the container type (`<:`, invariance); predicate vs value (`.||` does not short-circuit per element); exports and qualified names; unneeded Missings dependency; test redundancy.
- **Recurring error pattern (watch):** reading names in error messages letter by letter (`FactorsZoo`; "load_data.jl worked" taken to mean FactorZoo was loaded). Seen once.
- **Parked for 1.4:** is the maximum of exactly 300 a vendor cap, and is the minimum near −100 a cap or the natural limit?
