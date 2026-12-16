# Decisions Log

Log any choice that changes numbers, conclusions, architecture, or criteria.
Claude drafts entries from the discussion; the learner supplies each falsifier
in one line and confirms the entry. Pre-look commitments are the learner's
words, recorded verbatim. Rules: `learning/analysis-rules.md` (2026-12-14).

## Profiling Passes (Structure Only, No Outcomes)

- 2026-12-09 | Dataset: `202611RETURNS.xlsx` via `load_returns()` | Looked at: interior gaps per column (`count_interior_gaps`), plus one planted `NaN` to confirm the check sees gaps. (Logged by Claude 2026-12-14 from progress.md.)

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
    Threshold for "not maintained" (learner): "no release in 14 months or unfixed
    Julia breakage". Last TimeSeries release: v0.26.0, 2026-03-30.
  - Conflict with the 2026-12-09 entry (learner): "All factor will use numeric
    values, so we can be strict on element type being Float64." Factor inputs are
    `TimeArray{Float64}`; this replaces `AbstractVector{Float64}` there. Outputs
    are not promised to be `Float64` (ranks and quantile labels can be integers).

<!-- Format:
- **YYYY-MM-DD | <Decision Title>**
  - Choice: <What was chosen>
  - Alternatives considered: <What was rejected>
  - Reason and falsifier: <Why, and what evidence would reverse this choice>
-->
