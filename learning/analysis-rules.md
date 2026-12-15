# Analysis Rules

Copy this file to `learning/analysis-rules.md` when a project first touches
real data, then customize the domain checklists. The AI reads it before any
piece that touches real data or produces a result, checks its own code against
it, and reports what it found.

Tests check code. An analysis can have correct code and a wrong conclusion, so
these rules apply on top of the active track's loop: the 8 steps of the code
and quant track, or the 6-step core loop on any other track.

## Universal rules

**Who writes `learning/decisions.md` (agreed 2026-12-14):** the AI drafts
results-changing decisions from the discussion when they are made, marked
"drafted by Claude". The learner gives the falsifier in one line, in their own
words, before the entry is written, and confirms the entry; until then it is
marked unconfirmed. Pre-look commitments (hypothesis, failure criterion,
holdout split) are stated by the learner in chat and recorded verbatim. The AI
logs profiling passes and trial counts.

- **Before looking:** the learner states the hypothesis, the metric, the
  baseline, and what result would count as failure, in chat, before any
  outcome is examined. The AI records it word for word, with the date, in
  `learning/decisions.md`.
- **Count trials.** Every variant run against the same data is logged in
  `learning/decisions.md`, including Explore mode runs. The number of trials
  is reported next to the result.
- **Profile first.** Before any split exists, a first look at the whole file
  is allowed, limited to structure: shape, schema, frequency, date range,
  gaps, missing values and duplicates. It may not examine an outcome: no
  target, return or performance statistics, and no plot of a feature against
  an outcome. The AI logs the profiling pass in `learning/decisions.md`.
- **Holdout.** Any analysis that fits, tunes or selects something needs one.
  It is chosen after profiling and before any outcome is examined, set aside
  once and used once. The learner states the split in chat; the AI records
  it word for word in `learning/decisions.md`: what is held out, how it was
  chosen, and the date.
  After that, the AI never reads the holdout without the learner's explicit
  instruction.
- **Controls.** A negative control must show nothing: shuffled labels or
  dates, a random signal, a feature lagged the wrong way. A positive control
  must be recovered: a synthetic effect of known size.
- **Baseline.** A simple baseline exists before any complex model or signal is
  evaluated.
- **Time.** Every value is point-in-time: nothing from after the decision
  moment. Splits respect time order, with a gap. Scalers and parameters are
  fitted on the training window only.
- **No silent changes.** No dropping, filling, clipping, re-sorting or
  resampling without asking.
- **Too good.** A result that looks too good is a bug or leakage until shown
  otherwise.
- **Sensitivity.** The result is tested across plausible parameter changes
  and subperiods.
- **Reproducibility.** Each result records its seed, data snapshot and
  environment.

## Quant finance checklist

- look-ahead;
- survivorship;
- price adjustments and corporate actions;
- timestamps and time zones;
- units, frequency, return convention and annualisation;
- costs, slippage, constraints and capacity;
- overlapping observations in standard errors;
- multiple testing.

## Other domains

Add a checklist here for each new domain.
