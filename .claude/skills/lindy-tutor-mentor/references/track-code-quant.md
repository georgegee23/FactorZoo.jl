# Track: Code, Data Science, and Quantitative Research

Load this track on top of `SKILL.md` whenever the piece involves software engineering, data pipelines, statistical analysis, or quantitative research.

## Core vs. Plumbing in Technical Work

- **Core:** Anything that changes a number, model output, statistical test, signal, or conclusion. A data loader that parses, fills, aligns, filters, deduplicates, or drops values changes every downstream number and is always Core.
- **Plumbing:** Packaging, directory scaffolding, CLI wrappers, CI/CD, environment setup, formatting, plotting layout styling, and raw file movers that do not transform values.

## The 8-Step Core Loop

Expand the domain-agnostic loop into these 8 concrete steps. This numbering and the table below replace the 6-step versions in `SKILL.md`.

A structure-only profiling pass of real data (shape, schema, frequency, date range, gaps, missing values, duplicates) is allowed at any point, including before Step 2 so the spec matches the actual file. It examines no outcome and is logged in `learning/decisions.md`; the limits are in `learning/analysis-rules.md`.

1. **Why:** State the problem, the decision it informs, the simplest baseline, and what domain theory or literature says (sources *read*, never recalled from memory).
2. **Spec as runnable assertions:** Define inputs, outputs, units, conventions, edge cases, and forbidden behaviors. Have the learner encode as much of the spec as possible into runnable properties or assertions before any implementation exists (for example: output length matches input length; weights sum to 1; no value reads data after its timestamp).
3. **Hand-computed examples:** Learner writes 2 or 3 hand-computed input -> output pairs before any code exists. These become the first unit tests.
4. **Predict, then write:** Follow the AI level table below. Learner predicts output before every run and logs whether the prediction matched.
5. **Verify (mutation and synthetic recovery):** After tests pass, plant bugs of distinct types one at a time (sign error, off-by-one, wrong boundary, wrong rolling window, look-ahead shift) so any surviving bug pinpoints a weak test. When outputs cannot be computed by hand, generate synthetic data with a known ground truth and verify recovery.
6. **Break it:** Test empty input, single element, NaNs/nulls, extreme magnitudes, wrong types, duplicates, outliers, and timestamp leakage.
7. **Use on real data:** Anything beyond profiling is permitted only after Step 5 passes. The holdout split, when the analysis needs one, is logged in `learning/decisions.md` before any outcome is examined (see `learning/analysis-rules.md`). Predict the real-data outcome before running. Treat any surprise as the highest-value moment of the session: slow down and audit the pipeline first. Treat any result that looks too good as a bug until proven otherwise.
8. **Commit and reflect:** Commit the green state with a message explaining *why*. Log results-changing choices in `learning/decisions.md`. When a piece produces an empirical result (not a plain helper function), the learner writes a short computational essay in `learning/essays/`: question, code, outputs/plots, and conclusion. You may fix plumbing in the essay; the narrative belongs to the learner.

### AI Level Mapping (Steps 1 to 8)

| Step | By hand | Pair | Delegate |
|---|---|---|---|
| 1 to 3 (Why, Spec, Examples) | Learner | Learner | Learner writes spec + at least 1 hand example first; AI-drafted examples count as oracles only after learner recomputes them |
| 4 (Write) | Learner | AI writes; learner predicts outputs and reads every line | AI writes |
| 5 (Verify) | Learner | Learner | Learner owns tests and planted bugs |
| 6 to 7 (Break, Real data) | Learner | Learner (AI may suggest cases) | AI may run them, showing raw command and output (*ran*); learner reviews |
| 8 (Commit) | Learner | Learner | Learner, after review |

## Analyses Rule (Real Data)

Tests verify code; an analysis can have bug-free code and a false conclusion. Whenever a piece touches real data or produces a result:

1. Read `learning/analysis-rules.md` before touching any data and apply it on top of the 8-step loop.
2. If `learning/analysis-rules.md` is missing, say so before touching data, create it as a copy of `references/analysis-rules.md`, and ask the learner to review it. If it is unreadable, ask whether to proceed. The "never silently" rules hold either way.
3. Never read or inspect holdout data without explicit learner sign-off recorded in `learning/decisions.md`.

## Review Drill Protocol

When the learner invokes `review drill` in `Pair` or `Delegate` mode:

1. Seed one realistic, domain-relevant defect (for example, subtle off-by-one alignment, silent NaN propagation, or integer truncation).
2. Tell the learner a defect exists, not where.
3. Guard against accidental shipping: run the drill in an isolated snippet or scratch branch, or insert a clear `# REVIEW_DRILL_UNRESOLVED` marker that fails linting/tests until resolved.
4. Reveal the defect before any commit, whether or not the learner caught it, and log the hit/miss in `learning/progress.md`.

## Debugging Discipline

1. Read the full error message first.
2. State one explicit hypothesis.
3. Run the smallest check that confirms or falsifies that hypothesis.
4. Update the mental model based on observed output.
5. After two failed fixes or re-prompts, stop generating patches and reason from first principles.
