# Progress: FactorZoo.jl

Sessions since last Mentor review: 3 (last review 2026-12-14)

## Scoreboard
- Cold questions passed: 2/4 (2026-12-11, 1.3 container dispatch: pass; 2026-12-13, 1.6 cache conditions: fail; 2026-12-16, 1.6 deserialize-failure trace: pass; 2026-12-17, 1.3 `NaN` through `cumprod`: fail, right output but no mechanism)
- Predictions right: 21/28 (from 2026-12-11; Claude's counts, learner to confirm: 2026-12-15 8/10, 2026-12-16 8/8, 2026-12-17 1/2). 2026-12-17: right, `[NaN, 1.1] ≈ [NaN, 1.1]` is `false`; missed, "6 error" (got 3 fail, 3 error: `@test_throws` with the wrong exception type is a Fail). Right 2026-12-16: the pull fast-forwards; first call after a loader edit rebuilds; unqualified `check_timestamps` gives `UndefVarError`; all ids are 9 characters; an outside `allunique(colnames(...))` misses renamed duplicates; a tightened check in `src/` doesn't run on a cached `TimeArray`; `typeof.(load_raw())`; `[5.0, 5.0]` in percent compounds to 36. Misses 2026-12-15: "2 tests error" (the package failed to load: `Dates` only in `[extras]`); "4 pass" (0 passed: every `@test_throws` still expected `MethodError`, the edit was not saved). Earlier misses: after a comment-only edit to the loader, `load_returns()` reads the cache (it read Excel; 2026-12-13); duplicate dates throw in `TimeArray`; reversed dates throw; duplicate column names throw. Known misses before then: `Pkg.test` stops at the first failure; ~150 stocks with interior gaps (actual 0); "only `Float64[]` catches a missing guard".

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
| 1.3 What a missing value means | in progress (2026-12-09) | By hand | Build | - | container dispatch with a `Union{Missing,Float64}` element type (cold Q, pass); `NaN` through `cumprod` (cold Q, fail: right output, said "no cumulative product with gaps" instead of `NaN` arithmetic) |
| 1.4 Suspicious values | - | By hand | - | - | - |
| 1.5 Identifiers and survivorship | - | By hand | - | - | - |
| 1.6 Audit the loader | in progress (2026-12-16) | By hand | Build | after 2026-12-23 | full set of cache conditions (cold Q, fail: missed the loader-mtime condition and the failed-deserialize fallback); deserialize-failure trace (cold Q, pass; omitted the `@warn`) |
| 2.1 Why momentum | - | By hand | - | - | - |
| 2.2 Writing the spec | - | By hand | - | - | - |
| 2.3 Compounding and log returns | in progress (2026-12-17) | By hand | Build | - | first hand attempt multiplied raw returns (0.10 × −0.50); fixed after the $1 question (L1) |
| 2.4 Examples before code | - | By hand | - | - | - |
| 2.5 Implement for one series | in progress (2026-12-17) | By hand | Build | - | - |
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
- `@test_throws T expr` is a **Fail** (not an Error) when `expr` throws a different type; a plain `@test` that throws is an Error. Patched by experiment 2026-12-15, forgotten 2026-12-17 ("not sure what you are referring to"). Explained again (L2); patch by experiment next session.
- `using M: a, b` brings in only `a` and `b`: the learner read `UndefVarError` for the stub as "we have not defined the function" (2026-12-17). Variant of the patched "exports and qualified names" hole. Fix line 1 of `test/test_utils.jl`.

## Open Debts (Max 3)
- `examples/load_data.jl`: AI-built Core piece, reclassified when the loader rule changed. It turns empty cells into `NaN` and errors on non-numeric cells. Audit step 1 (decision points) mostly done 2026-12-11: learner added `allunique` checks for dates and ids, removed a false comment (TimeArray does not reject duplicate dates; it renames duplicate names to `A_1` and re-sorts reversed dates), and made the cache depend on `mtime(@__FILE__)`. 2026-12-16: learner wired in `check_timestamps` and dropped `allunique(dates)`; split into `load_raw` (raw pieces, cached) and `load_returns` (all checks every call), designed by the learner and written by Claude under "just show me"; learner's check passed (new output identical to the old cached `TimeArray`). The id-format check (`check_ids`, every call) is designed but not built. Still open: sheet and range in `load_raw`, `Date.()` truncating a DateTime; then steps 2, 3, 5. Real-data results that pass through it are provisional until repaid. (opened 2026-12-11)

## Open Deep-Dive Threads (Max 3)
- None open. Parked threads are listed under Rolled Summary.

## Next Step
- `returns_to_index` (2.5), at step 4: six vector tests are written in `test/test_utils.jl` (3 values, 3 throws). Next: add `returns_to_index` to line 1's import; predict pass, fail and error against the stub (which throws `ErrorException`), then run; then predict-then-write the function (it may reuse `count_interior_gaps`), then mutation; then the `TimeArray` method. Still open: does the column error name the first bad column or all of them? The spec is in `learning/decisions.md` (2026-12-16). The docstring draft in `src/utils.jl` says `return_to_index` and `--> v`; check both against the spec.
- Falsifiers pending in `learning/decisions.md`: the raw-cache threshold, restated relative to the XLSX parse or the `TimeArray` cache (the learner's 5 s is above today's 4.1 s parse); the `returns_to_index` spec; the 2026-12-09 lenient/strict entry (still Claude's).
- Conflict to resolve: the old pending decision "convert percent to decimal once, at load" against the learner's 2026-12-16 answer "adjust after load"; `load_returns` currently does no unit conversion.
- `check_ids` (about 10 minutes): CUSIP only for now; runs on every call in `load_returns`.
- Remaining loader audit points: sheet and range in `load_raw`; `Date.()` on a DateTime; then step 2, the loader spec as runnable assertions.
- Planned cold question (after 2026-12-23): which checks can run on a cached result and which can't, on a fresh example. (1.6)
- Mode: ask at startup (Sprint or Full).
## Recent Sessions (Keep Last 5)
- **2026-12-17** | Piece: `returns_to_index` (2.5), hand examples and tests | Cold Q: 1.3 `NaN` through `cumprod`, fail (right output, no mechanism) | Max hint: L2 (`@test_throws` rule; `using M: a, b` imports only the listed names) | Predictions: 1/2 | Note: hand examples first multiplied raw returns, then all five right after the $1 question; decided that `0.0` after −1 throws (`0/0` is `NaN`, so no return can follow a total loss). Found `isapprox(...; nans = true)` from the help. Six tests written; a run gave 3 fail and 3 error because the name isn't imported. Mode: Full (assumed; not answered).
- **2026-12-16** | Piece: loader design (1.6), then the `returns_to_index` spec (2.5) | Cold Q: 1.6 deserialize-failure trace, pass (omitted the `@warn`) | Max hint: L2 (placement rule: checks before `serialize` run once per cache build); "just show me" for the loader split, with the learner's check | Predictions: 8/8 | Note: decided TimeArray throughout (TimeSeries maintenance checked; TSFrames fails the learner's falsifier); `check_timestamps` signature to `::TimeArray`; wired into the loader. Rule stated by the learner: checks that catch damage done during construction stay in the loader. Chose the raw-piece cache after timing it (0.36 s against 0.019 s per call; XLSX parse 4.1 s). Patched: `|>` binds tighter than `!=`; a diagnostic doesn't guard. CUSIP profiling pass: 0 ids not 9 characters. The examples manifest was re-resolved as plumbing.
- **2026-12-15** | Piece: `check_timestamps` (date validity, from the 2026-12-14 decision) | Cold Q: none (1.6 recheck due after today) | Max hint: L3 (`=== ts_valid` line given; doctest example block written by Claude as plumbing) | Predictions: 8/10 | Note: tests in `test_utils.jl` with isolated inputs (each trips one guard, `unchecked=true` for the unordered case); all three guards and the return value proven by mutation; `typeof(...) == typeof(...)` shown too weak by a mutant that returns an empty array. Patched by experiment: `@test_throws` semantics (wrong type or no throw is a Fail), `issorted` allows equal neighbours, a blank line detaches a docstring, `[extras]` deps are test-only. Plumbing: root and docs manifests re-resolved after the pull; docs env got Dates and TimeSeries, `DocTestSetup` loads them; DocStringExtensions pinned to 0.9.5 by TimeSeries.
- **2026-12-14** | Piece: Mentor review | Cold Q: n/a | Max hint: none | Predictions: n/a | Note: top pattern: predicts a guard or error where the library proceeds silently (`TimeArray` duplicates and order, cache rebuild); explained concepts don't stick, experiments do. Calibration 4/8. Lindy: move the loader audit from cache mechanics to value-changing points; GitHub tooling stays plumbing. Transfer: date checks belong on the `TimeArray`, in the loader, and throw. Pruned: review-drill line, Unit 0 decay checks, deep-dive threads parked; core ideas adopted.
- **2026-12-13** | Piece: loader audit, cache conditions (1.6), Sprint | Cold Q: 1.6 cache conditions, fail (named refresh, cache exists, cache vs workbook; missed loader mtime and failed deserialize) | Max hint: L3 (`@__FILE__` concept, then the `mtime` check line) | Predictions: 0/1 | Note: hole "`@__FILE__` names the Excel file" opened and patched by experiment (cache mtime 02:05 UTC after loader edit 01:25 UTC, so the call read Excel). Plumbing the same day: mojibake in progress.md, CompatHelper missing setup-julia, stale CI and loader comments.

## Rolled Summary (Older Sessions)
- **2026-12-03 placement:** 0.1 and 0.4 skipped; holes on Revise structs and stdlibs patched by experiment; ran two probes before predicting.
- **2026-12-03 first commit:** decided what to track (examples Manifest yes, vendor data no); commit a5ff71b.
- **2026-12-11 migration:** progress.md moved to the lindy-tutor-mentor template; `learning/analysis-rules.md` copied; loader logged as debt.
- **2026-12-03 setup:** skeleton, examples environment (FactorZoo, Alphalytics, TimeSeries, XLSX) and loader built by the AI.
- **2026-12-11 session:** loader audit (1.6); cold Q 1.3 container dispatch, pass; max hint L2; predictions 4/7. Pushed without `git commit` (patched); negated the cache condition with "and" instead of "or" (patched); found that `TimeArray` silently accepts duplicate dates and renames duplicate names; added `allunique` guards and loader-mtime cache invalidation.
- **2026-12-09 session:** `count_interior_gaps`, full loop; real data gave 0 interior gaps against a guess of ~150, and a planted `NaN` confirmed the pipeline sees gaps. Max hint L3; cold Q not asked.
- **2026-12-09 detail:** `count_interior_gaps` in `src/utils.jl` is internal, has a lenient `RealVec` signature (it is a diagnostic), a local `isgap`, a guard for no valid values, and counts on a view. 15 tests in `test/test_utils.jl`; removing the guard gave 5 errors, as predicted. Commit b5d8936, pushed to GitHub; tests green on Julia 1.10, 1 and pre-release; docs job red on the doctest.
- **Decisions to move into `learning/decisions.md` (Claude drafts, learner gives falsifier; profiling pass logged 2026-12-14):** convert percent returns to decimals once, at load; missing data becomes `NaN` once, at load; diagnostics accept lenient input types, computations are strict; date validity (sorted, unique) is checked by its own function on the `TimeArray`, run in the loader, and throws on failure, because a factor on a `Vector{Float64}` cannot see dates (2026-12-14). Also log the 2026-12-09 interior-gap count as a profiling pass.
- **Patched holes:** Revise struct redefinition; stdlib availability; gitignore directory patterns; what to track; `git add` is not a push; `Pkg.test` keeps going after an error; `NaN` vs `missing` and `||` order; dispatch looks at the container type (`<:`, invariance); predicate vs value (`.||` does not short-circuit per element); exports and qualified names; unneeded Missings dependency; test redundancy; `@__FILE__` names the source file it is written in, not the data file (2026-12-13, by experiment).
- **Recurring error pattern (watch):** reading names in error messages letter by letter (`FactorsZoo`; "load_data.jl worked" taken to mean FactorZoo was loaded). Seen once.
- **Parked threads (moved 2026-12-14):** runs of `0.0` returns, vendor-filled or no trading? needs volume or prices (1.4); `returns_to_index`: is the interior-gap rule still needed, invalidate the whole series or only after the gap, strict `Float64` signature (2.5); `NaN` mixes "data missing" with "computation undefined", so `count_interior_gaps` on a factor's output would count both (6).
- **Parked for 1.4:** is the maximum of exactly 300 a vendor cap, and is the minimum near −100 a cap or the natural limit?
