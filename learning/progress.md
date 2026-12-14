# Progress: FactorZoo.jl

Sessions since last Mentor review: 5 (placement, git, count_interior_gaps, loader audit, cache-conditions sprint; setup and the 2026-12-11 migration not counted). **Mentor review due.**

## Scoreboard
- Cold questions passed: 1/2 (2026-12-11, 1.3 container dispatch: pass; 2026-12-13, 1.6 cache conditions: fail)
- Predictions right: 4/8 (from 2026-12-11). Misses: after a comment-only edit to the loader, `load_returns()` reads the cache (it read Excel; 2026-12-13); duplicate dates throw in `TimeArray`; reversed dates throw; duplicate column names throw. Known misses before then: `Pkg.test` stops at the first failure; ~150 stocks with interior gaps (actual 0); "only `Float64[]` catches a missing guard".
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
| 1.3 What a missing value means | in progress (2026-12-09) | By hand | Build | - | container dispatch with a `Union{Missing,Float64}` element type (cold Q, pass) |
| 1.4 Suspicious values | - | By hand | - | - | - |
| 1.5 Identifiers and survivorship | - | By hand | - | - | - |
| 1.6 Audit the loader | needs review (2026-12-13) | By hand | Build | cold Q again after 2026-12-15 | full set of cache conditions (cold Q, fail: missed the loader-mtime condition and the failed-deserialize fallback) |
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
- `examples/load_data.jl`: AI-built Core piece, reclassified when the loader rule changed. It turns empty cells into `NaN` and errors on non-numeric cells. Audit step 1 (decision points) mostly done 2026-12-11: learner added `allunique` checks for dates and ids, removed a false comment (TimeArray does not reject duplicate dates; it renames duplicate names to `A_1` and re-sorts reversed dates), and made the cache depend on `mtime(@__FILE__)`. Still open: CUSIP-length assumption (where it lives), sheet/range on line 40, `Date.()` truncating a DateTime; then steps 2, 3, 5. Real-data results that pass through it are provisional until repaid. (opened 2026-12-11)

## Open Deep-Dive Threads (Max 3)
- Runs of `0.0` returns: vendor-filled weeks or genuinely no trading? Returns alone can't tell; needs volume or prices. (Unit 1.3/1.4) (opened 2026-12-09)
- `returns_to_index` after finding no interior `NaN`s in the data: is the interior-gap rule still needed? Still open: invalidate the whole series or only after the gap; strict `Float64` signature. (opened 2026-12-09)
- `NaN` mixes "data missing" with "computation undefined" (zero volatility gives 0/0); `count_interior_gaps` on a factor's output would count those. (Unit 6) (opened 2026-12-09)

## Next Step
- Resume the loader audit: run `all(length.(string.(colnames(R))) .== 9)` and report the count of failures; decide where the id-format assumption lives (loader, keyword argument, or research script plus `learning/decisions.md`).
- Then the remaining audit points (line 40 sheet and range; `Date.()` on a DateTime), then step 2: the loader spec as runnable assertions and hand examples.
- Still pending: start `learning/decisions.md` (learner writes); nominate core ideas (Phase 0 step 3).
- Mentor review is due (5 sessions); offer it at the start of the next session.
- Planned cold question (after 2026-12-15): a fresh angle on the cache conditions, e.g. which edits to which files invalidate the cache, or what happens when deserialize fails. (1.6, needs review)
- Mode: ask at startup (Sprint or Full).
## Recent Sessions (Keep Last 5)
- **2026-12-13** | Piece: loader audit, cache conditions (1.6), Sprint | Cold Q: 1.6 cache conditions, fail (named refresh, cache exists, cache vs workbook; missed loader mtime and failed deserialize) | Max hint: L3 (`@__FILE__` concept, then the `mtime` check line) | Predictions: 0/1 | Note: hole "`@__FILE__` names the Excel file" opened and patched by experiment (cache mtime 02:05 UTC after loader edit 01:25 UTC, so the call read Excel). Plumbing the same day: mojibake in progress.md, CompatHelper missing setup-julia, stale CI and loader comments.
- **2026-12-03** | Piece: first commit (0.3 git) | Cold Q: n/a | Max hint: not recorded | Predictions: not counted | Note: decided what to track (examples Manifest yes, vendor data no) and made commit a5ff71b.
- **2026-12-11** | Piece: loader audit (1.6) | Cold Q: 1.3 container dispatch, pass | Max hint: L2 (ternary; concepts for `include`, `@__FILE__`, macros on request) | Predictions: 4/7 | Note: earlier the same day pushed without `git commit` (git-areas hole variant, patched); negated the cache condition with "and" instead of "or" (patched); found that `TimeArray` silently accepts duplicate dates and renames duplicate names; added `allunique` guards and loader-mtime cache invalidation.
- **2026-12-09** | Piece: `count_interior_gaps` | Cold Q: not asked (planned git-staging check skipped) | Max hint: L3 (syntax lines for assignment and for flipping a predicate) | Predictions: not counted | Note: full loop; real data gave 0 interior gaps against a guess of ~150, and a planted `NaN` confirmed the pipeline sees gaps.
- **2026-12-11** | Piece: migration to the lindy-tutor-mentor skill | Cold Q: n/a | Max hint: none | Predictions: n/a | Note: progress.md moved to the new template; `learning/analysis-rules.md` copied; loader logged as debt.

## Rolled Summary (Older Sessions)
- **2026-12-03 placement:** 0.1 and 0.4 skipped; holes on Revise structs and stdlibs patched by experiment; ran two probes before predicting.
- **2026-12-03 setup:** skeleton, examples environment (FactorZoo, Alphalytics, TimeSeries, XLSX) and loader built by the AI.
- **2026-12-09 detail:** `count_interior_gaps` in `src/utils.jl` is internal, has a lenient `RealVec` signature (it is a diagnostic), a local `isgap`, a guard for no valid values, and counts on a view. 15 tests in `test/test_utils.jl`; removing the guard gave 5 errors, as predicted. Commit b5d8936, pushed to GitHub; tests green on Julia 1.10, 1 and pre-release; docs job red on the doctest.
- **Decisions to move into `learning/decisions.md` (learner writes):** convert percent returns to decimals once, at load; missing data becomes `NaN` once, at load; diagnostics accept lenient input types, computations are strict. Also log the 2026-12-09 interior-gap count as a profiling pass.
- **Patched holes:** Revise struct redefinition; stdlib availability; gitignore directory patterns; what to track; `git add` is not a push; `Pkg.test` keeps going after an error; `NaN` vs `missing` and `||` order; dispatch looks at the container type (`<:`, invariance); predicate vs value (`.||` does not short-circuit per element); exports and qualified names; unneeded Missings dependency; test redundancy; `@__FILE__` names the source file it is written in, not the data file (2026-12-13, by experiment).
- **Recurring error pattern (watch):** reading names in error messages letter by letter (`FactorsZoo`; "load_data.jl worked" taken to mean FactorZoo was loaded). Seen once.
- **Parked for 1.4:** is the maximum of exactly 300 a vendor cap, and is the minimum near −100 a cap or the natural limit?
