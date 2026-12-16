# Decisions Log

Log any choice that changes numbers, conclusions, architecture, or criteria.
Claude drafts entries from the discussion; the learner supplies each falsifier
in one line and confirms the entry. Pre-look commitments are the learner's
words, recorded verbatim. Rules: `learning/analysis-rules.md` (2026-12-14).

## Profiling Passes (Structure Only, No Outcomes)

- 2026-12-09 | Dataset: `202611RETURNS.xlsx` via `load_returns()` | Looked at: interior gaps per column (`count_interior_gaps`), plus one planted `NaN` to confirm the check sees gaps. (Logged by Claude 2026-12-14 from progress.md.)

- 2026-12-16 | Dataset: `202611RETURNS.xlsx` via `load_returns()` | Looked at: id length (`count(length.(string.(colnames(rets))) .!= 9)` = 0); also `check_timestamps` passed on the rebuilt load. Predicted: all 9 characters. No return values examined. (Logged by Claude.)

## Holdout and Split Commitments (Record After Profiling, Before Any Outcome Is Examined)

## Hypotheses (Record Before Looking)

## Trial Counts (Every Variant, Including Explore Runs)

## Results-Changing Decisions

- **2026-12-09 | Diagnostics accept lenient input types; computations are strict**
  *(Drafted by Claude 2026-12-14. Unconfirmed: the falsifier below is Claude's; learner to replace it with their own one line.)*
  - Choice: Diagnostics such as `count_interior_gaps` accept `RealVec`
    (`AbstractVector{<:Union{Real, Missing}}`), so they run on raw or half-cleaned
    data. Functions whose output feeds results (factors, `returns_to_index`) accept
    only `AbstractVector{Float64}`, with gaps already `NaN` (converted at load).
  - Alternatives considered: strict everywhere (a diagnostic would fail on the raw
    data it exists to inspect); lenient everywhere (`missing` or integers could reach
    a factor and change values or element types without an error).
  - Reason and falsifier: a diagnostic only reports, so messy input is its job; a
    computation's output becomes a result, so wrong input should fail at the call
    with a `MethodError`. Reverse it if strict signatures force conversions at every
    call site that introduce their own errors, or if a lenient diagnostic gives a
    wrong count on some input type.
  - Code check (2026-12-14): `count_interior_gaps` matches (`src/utils.jl:22`).
    `returns_to_index` does not: the stub takes `RealVec` (`src/utils.jl:40`).
    The decision stands; the signature changes when the function is built (2.5).
  - Amended 2026-12-16: for dated data, the strict input type is
    `TimeArray{Float64}` (see "TimeArray throughout").

- **2026-12-16 | TimeArray throughout: factors take and return `TimeArray`**
  *(Drafted by Claude 2026-12-16; falsifier and conflict resolution from the learner, 2026-12-16.)*
  - Choice: package functions that work on dated data (factors, `check_timestamps`)
    take and return `TimeArray`; TimeSeries stays a dependency of the package.
  - Alternatives considered: plain vectors or matrices inside, with a thin wrapper
    attaching dates at the boundary (portable core, but the wrapper owns alignment).
  - Reason and falsifier: Alphalytics, the evaluation tool, takes `TimeArray`
    (`rows_spearmanr`, `compute_quantiles_returns`, `spearman_factor_decay`), and
    keeping dates attached to values guards against look-ahead. Known cost:
    TimeSeries accepts duplicate dates, renames duplicate column names, and re-sorts
    reversed dates without warning, so every entry point needs `check_timestamps`.
    Falsifier (learner, verbatim): "If alphalytics changes it's default data type,
    the integration will not be seemless, also if TimeSeries is not maintained."
    Threshold for "not maintained" (learner): "no release in 18 months or unfixed
    Julia breakage". Last TimeSeries release: v0.26.0, 2026-03-30.
  - Conflict with the 2026-12-09 entry (learner): "All factor will use numeric
    values, so we can be strict on element type being Float64." Factor inputs are
    `TimeArray{Float64}`; this replaces `AbstractVector{Float64}` there. Outputs
    are not promised to be `Float64` (ranks and quantile labels can be integers).

- **2026-12-16 | Loader split: `load_raw` for inspection, strict `load_returns` for computation**
  *(Drafted by Claude 2026-12-16; falsifier from the learner; confirmed by the learner 2026-12-16.)*
  - Choice: `load_raw` returns the pieces before construction (`dates`, `ids`,
    `vals`), with nothing renamed or re-sorted. `load_returns` calls `load_raw`
    (one parse path, so the two can't disagree), then builds the
    `TimeArray` and runs every data check, throwing on failure. `load_returns` is
    the only way into factor code, on every refresh; `load_raw` is for diagnosis
    when `load_returns` throws. Factor functions also call `check_timestamps` on
    their input.
  - Alternatives considered: throw with no raw path (nothing to inspect); warn and
    return the renamed `TimeArray` (renamed columns can't be told apart from real
    ids); a `strict` keyword (the same problem when false); returning `(ta, issues)`.
  - Reason and falsifier: some damage happens during construction (duplicate ids
    become `A`, `A_1`), so it has to be caught before the `TimeArray` exists, and
    cleaning has to happen on the raw pieces. With a raw path available,
    `load_returns` can be strict. Falsifier (learner, verbatim, revised
    2026-12-16): "If a parsing fix lands in only one loader, they disagree"
    (first version: "the data always has issues that have to be addressed, then we
    don't need load_returns"; withdrawn, because cleaning adds a step but keeps the
    split).
  - Amended 2026-12-16 (from the discussion; confirmed by the learner): `load_returns` writes the
    cache. Checks fall into two kinds. Build-time checks guard against construction
    damage (`allunique(ids)`, the header check); they run before the `TimeArray`
    exists, so only when the cache is rebuilt. Every-call checks (`check_timestamps`,
    id format) run on the `TimeArray` on every call, cached or not, so a check
    tightened in `src/` applies at once. Known gap: tightening a build-time check
    needs `load_returns(refresh=true)`, because the cache doesn't watch `src/`.
    Learner addition: `check_timestamps` also runs before `serialize`, "so any saved
    cache is clean" (clean under the rules at build time; the every-call run covers
    later rules).
  - Superseded 2026-12-16 (learner's choice; unconfirmed, falsifier pending): the cache
    holds the raw pieces from `load_raw`, not the `TimeArray`. Every call of
    `load_returns` converts, runs all checks once (including `allunique(ids)`) and
    builds the `TimeArray`, so there is one kind of check and no stale-cache gap.
    Measured (*ran*, warm): raw-cache call about 0.36 s (deserialize `Matrix{Any}`
    0.27 s, 20.1 MiB, plus convert, check and build 0.088 s), against 0.019 s for a
    `TimeArray` cache and 4.1 s for the XLSX parse. Falsifier (learner, verbatim):
    "If a call takes over 5 seconds" (learner chose to restate it relative to the
    XLSX parse or the `TimeArray` cache; restatement pending, entry unconfirmed).
    Implemented 2026-12-16 by Claude ("just show
    me"); learner's check (*ran*): `typeof.(load_raw())` gave
    `(Vector{Any}, Vector{Any}, Matrix{Any})` as predicted, and the new
    `load_returns()` matched the old cached `TimeArray` in values, dates and ids.

- **2026-12-16 | `returns_to_index` spec: strict, one column at a time**
  *(Drafted by Claude 2026-12-16 from the discussion. Unconfirmed: falsifier pending.)*
  - Choice: input is decimal returns (percent is converted before the call). A
    vector method `returns_to_index(r::AbstractVector{Float64})` does the math; a
    `TimeArray{Float64}` method applies it to each column, keeping dates and ids.
    Same dates as the input, `index[1] = 1 + r[1]` (no invented base date).
    Leading and trailing `NaN` stay `NaN`; an interior `NaN` throws. A return
    below −1 throws (catches bad data and some percent input; the docstring says
    it misses percent series with no value below −1). −1 is allowed; after it only
    `NaN` may follow (a `0.0` claims the stock still traded). A bad column throws,
    naming it.
  - Alternatives considered: start at 1 on an invented earlier date (needs a guessed
    frequency; the 52-week high is a ratio, so the base doesn't matter); carry the
    last level over a gap, or `NaN` only at the gap, or `NaN` after it; set a bad
    column to `NaN` and warn; one call that throws for the whole `TimeArray` without
    a vector method.
  - Reason and falsifier: computations are strict (2026-12-09); the vector method
    is composable and fits "TimeArray throughout" as a building block. The data are
    price returns (learner), so the index tracks price, as in George and Hwang's
    52-week high. Falsifier (learner): pending.

<!-- Format:
- **YYYY-MM-DD | <Decision Title>**
  - Choice: <What was chosen>
  - Alternatives considered: <What was rejected>
  - Reason and falsifier: <Why, and what evidence would reverse this choice>
-->
