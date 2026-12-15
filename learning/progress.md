# Progress: FactorZoo.jl

Sessions since last Mentor review: 1 (last review 2026-12-14)

## Scoreboard
- Cold questions passed: 1/2 (2026-12-11, 1.3 container dispatch: pass; 2026-12-13, 1.6 cache conditions: fail)
- Predictions right: 12/18 (from 2026-12-11; Claude's count for 2026-12-15 is 8/10, learner to confirm). Misses 2026-12-15: "2 tests error" (the package failed to load: `Dates` only in `[extras]`); "4 pass" (0 passed: every `@test_throws` still expected `MethodError`, the edit was not saved). Earlier misses: after a comment-only edit to the loader, `load_returns()` reads the cache (it read Excel; 2026-12-13); duplicate dates throw in `TimeArray`; reversed dates throw; duplicate column names throw. Known misses before then: `Pkg.test` stops at the first failure; ~150 stocks with interior gaps (actual 0); "only `Float64[]` catches a missing guard".

## Topics

Status terms (from the skill): in progress · solid · confirmed · needs review. Statuses marked *old* were given under the earlier, looser definitions and need a cold question before they count.

| Topic | Status (Date) | AI Level | Route | Next Decay Check | Probes Used (angles only) |
|---|---|---|---|---|---|
| 0.1 Environments | solid *old*, placement (2026-12-03) | Pair | Spec | dropped: plumbing (2026-12-14) | which environment `using` resolves from; stdlib availability |
| 0.2 Revise loop and tests | solid *old* (2026-12-03) | Pair | Spec | dropped: plumbing (2026-12-14) | Revise and struct redefinition |
| 0.3 Git in small steps | solid *old* (2026-12-03) | Pair | Spec | dropped: plumbing (2026-12-14) | gitignore directory pattern; what to track; staged vs modified |
| 0.4 Reading Julia errors | solid *old*, placement (2026-12-03) | Pair | Spec | dropped: plumbing (2026-12-14) | placement probe (angle not recorded) |
| 1.1 Shape, frequency, timestamps | - | By hand | - | - | - |
| 1.2 Units and scale | - | By hand | Build | - | - |
| 1.3 What a missing value means | in progress (2026-12-09) | By hand | Build | - | container dispatch with a `Union{Missing,Float64}` element type (cold Q, pass) |
| 1.4 Suspicious values | - | By hand | - | - | - |
| 1.5 Identifiers and survivorship | - | By hand | - | - | - |
| 1.6 Audit the loader | needs review (2026-12-13) | By hand | Build | cold Q again after 2026-12-15 | full set of cache conditions (cold Q, fail: missed the loader-mtime condition and the failed-deserialize fallback) |
| 2.1 Why momentum | - | By hand | - | - | - |
| 2.2 Writing the spec | - | By hand | - | - | - |
| 2.3 Compounding and log returns | - | By hand | Build | - | - |
| 2.4 Examples before code | - | By hand | - | - | - |
| 2.5 Implement for one series | - | By hand | Build | - | - |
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
| 5.1 Timing and alignment | - | By hand | Build | - | - |
| 5.2 Information coefficient | - | By hand | - | - | - |
| 5.3 Quantiles, spread, turnover | - | By hand | - | - | - |
| 5.4 Decay | - | By hand | - | - | - |
| 5.5 Significance, factor zoo | - | By hand | Build | - | - |
| 5.6 Writing up a factor | - | By hand | - | - | - |
| Units 6–10 | - | By hand | - | - | - |

**Core ideas (adopted 2026-12-14; Build route once):** (a) timing and look-ahead (5.1, also 2.2); (b) units and compounding (1.2, 2.3); (c) what a missing value means and how `NaN` spreads (1.3); (d) off-by-one windows (2.5); (e) multiple testing (5.5). Routes for other topics are set when they start.

## Open Holes
- None open. Patched holes are listed under Rolled Summary.

## Open Debts (Max 3)
- `examples/load_data.jl`: AI-built Core piece, reclassified when the loader rule changed. It turns empty cells into `NaN` and errors on non-numeric cells. Audit step 1 (decision points) mostly done 2026-12-11: learner added `allunique` checks for dates and ids, removed a false comment (TimeArray does not reject duplicate dates; it renames duplicate names to `A_1` and re-sorts reversed dates), and made the cache depend on `mtime(@__FILE__)`. Still open: CUSIP-length assumption (where it lives), sheet/range on line 40, `Date.()` truncating a DateTime; then steps 2, 3, 5. Real-data results that pass through it are provisional until repaid. (opened 2026-12-11)

## Open Deep-Dive Threads (Max 3)
- None open. Parked threads are listed under Rolled Summary.

## Next Step
- Answer the two open questions: where in `examples/load_data.jl` the call to `check_timestamps` goes, and whether `allunique(dates) || error(...)` stays once it is there (one sentence why).
- Decide (for `learning/decisions.md`): `check_timestamps` is the only reason TimeSeries is a dependency of the package. Keep it, or move the check to the loader side / make it take a `Vector{Date}`? Raised 2026-12-15 with the question "is TimeSeries the right package?".
- Open from 2026-12-11: does `TimeArray{<:Any,<:Any,<:Any}` accept anything plain `TimeArray` would not? (REPL: `TimeArray{<:Any,<:Any,<:Any} == TimeArray`)
- Resume the loader audit: run `all(length.(string.(colnames(R))) .== 9)` and report the count of failures; decide where the id-format assumption lives (loader, keyword argument, or research script plus `learning/decisions.md`).
- Then the remaining audit points (line 40 sheet and range; `Date.()` on a DateTime), then step 2: the loader spec as runnable assertions and hand examples.
- `learning/decisions.md` started 2026-12-14 (Claude drafts, learner gives each falsifier). Pending: falsifiers for the four waiting decisions; the code check of "percent to decimal at load" against the loader is part of the 1.6 audit (learner).
- Planned cold question (after 2026-12-15): a fresh angle on the cache conditions, e.g. which edits to which files invalidate the cache, or what happens when deserialize fails. (1.6, needs review)
- Mode: ask at startup (Sprint or Full).
## Recent Sessions (Keep Last 5)
- **2026-12-15** | Piece: `check_timestamps` (date validity, from the 2026-12-14 decision) | Cold Q: none (1.6 recheck due after today) | Max hint: L3 (`=== ts_valid` line given; doctest example block written by Claude as plumbing) | Predictions: 8/10 | Note: tests in `test_utils.jl` with isolated inputs (each trips one guard, `unchecked=true` for the unordered case); all three guards and the return value proven by mutation; `typeof(...) == typeof(...)` shown too weak by a mutant that returns an empty array. Patched by experiment: `@test_throws` semantics (wrong type or no throw is a Fail), `issorted` allows equal neighbours, a blank line detaches a docstring, `[extras]` deps are test-only. Plumbing: root and docs manifests re-resolved after the pull; docs env got Dates and TimeSeries, `DocTestSetup` loads them; DocStringExtensions pinned to 0.9.5 by TimeSeries.
- **2026-12-14** | Piece: Mentor review | Cold Q: n/a | Max hint: none | Predictions: n/a | Note: top pattern: predicts a guard or error where the library proceeds silently (`TimeArray` duplicates and order, cache rebuild); explained concepts don't stick, experiments do. Calibration 4/8. Lindy: move the loader audit from cache mechanics to value-changing points; GitHub tooling stays plumbing. Transfer: date checks belong on the `TimeArray`, in the loader, and throw. Pruned: review-drill line, Unit 0 decay checks, deep-dive threads parked; core ideas adopted.
- **2026-12-13** | Piece: loader audit, cache conditions (1.6), Sprint | Cold Q: 1.6 cache conditions, fail (named refresh, cache exists, cache vs workbook; missed loader mtime and failed deserialize) | Max hint: L3 (`@__FILE__` concept, then the `mtime` check line) | Predictions: 0/1 | Note: hole "`@__FILE__` names the Excel file" opened and patched by experiment (cache mtime 02:05 UTC after loader edit 01:25 UTC, so the call read Excel). Plumbing the same day: mojibake in progress.md, CompatHelper missing setup-julia, stale CI and loader comments.
- **2026-12-11** | Piece: loader audit (1.6) | Cold Q: 1.3 container dispatch, pass | Max hint: L2 (ternary; concepts for `include`, `@__FILE__`, macros on request) | Predictions: 4/7 | Note: earlier the same day pushed without `git commit` (git-areas hole variant, patched); negated the cache condition with "and" instead of "or" (patched); found that `TimeArray` silently accepts duplicate dates and renames duplicate names; added `allunique` guards and loader-mtime cache invalidation.
- **2026-12-09** | Piece: `count_interior_gaps` | Cold Q: not asked (planned git-staging check skipped) | Max hint: L3 (syntax lines for assignment and for flipping a predicate) | Predictions: not counted | Note: full loop; real data gave 0 interior gaps against a guess of ~150, and a planted `NaN` confirmed the pipeline sees gaps.

## Rolled Summary (Older Sessions)
- **2026-12-03 placement:** 0.1 and 0.4 skipped; holes on Revise structs and stdlibs patched by experiment; ran two probes before predicting.
- **2026-12-03 first commit:** decided what to track (examples Manifest yes, vendor data no); commit a5ff71b.
- **2026-12-11 migration:** progress.md moved to the lindy-tutor-mentor template; `learning/analysis-rules.md` copied; loader logged as debt.
- **2026-12-03 setup:** skeleton, examples environment (FactorZoo, Alphalytics, TimeSeries, XLSX) and loader built by the AI.
- **2026-12-09 detail:** `count_interior_gaps` in `src/utils.jl` is internal, has a lenient `RealVec` signature (it is a diagnostic), a local `isgap`, a guard for no valid values, and counts on a view. 15 tests in `test/test_utils.jl`; removing the guard gave 5 errors, as predicted. Commit b5d8936, pushed to GitHub; tests green on Julia 1.10, 1 and pre-release; docs job red on the doctest.
- **Decisions to move into `learning/decisions.md` (Claude drafts, learner gives falsifier; profiling pass logged 2026-12-14):** convert percent returns to decimals once, at load; missing data becomes `NaN` once, at load; diagnostics accept lenient input types, computations are strict; date validity (sorted, unique) is checked by its own function on the `TimeArray`, run in the loader, and throws on failure, because a factor on a `Vector{Float64}` cannot see dates (2026-12-14). Also log the 2026-12-09 interior-gap count as a profiling pass.
- **Patched holes:** Revise struct redefinition; stdlib availability; gitignore directory patterns; what to track; `git add` is not a push; `Pkg.test` keeps going after an error; `NaN` vs `missing` and `||` order; dispatch looks at the container type (`<:`, invariance); predicate vs value (`.||` does not short-circuit per element); exports and qualified names; unneeded Missings dependency; test redundancy; `@__FILE__` names the source file it is written in, not the data file (2026-12-13, by experiment).
- **Recurring error pattern (watch):** reading names in error messages letter by letter (`FactorsZoo`; "load_data.jl worked" taken to mean FactorZoo was loaded). Seen once.
- **Parked threads (moved 2026-12-14):** runs of `0.0` returns, vendor-filled or no trading? needs volume or prices (1.4); `returns_to_index`: is the interior-gap rule still needed, invalidate the whole series or only after the gap, strict `Float64` signature (2.5); `NaN` mixes "data missing" with "computation undefined", so `count_interior_gaps` on a factor's output would count both (6).
- **Parked for 1.4:** is the maximum of exactly 300 a vendor cap, and is the minimum near −100 a cap or the natural limit?
