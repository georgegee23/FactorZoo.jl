# FactorZoo.jl

@AGENTS.md

## This project

A Julia package of stock factors, built one function at a time so that the
author learns while building. The learning plan is `learning/curriculum-map.md`
and the current status is `learning/progress.md`. When tutoring, follow
`.claude/skills/lindy-tutor-mentor/SKILL.md` and its code and quant track,
using `learning/` as the course folder. That skill overrides other tutoring
skills, including socratic-code-tutor.

## Layout

- `src/`: package code. Student-written; the assistant gives hints, not solutions.
- `test/`: tests. Run with `julia --project -e "using Pkg; Pkg.test()"`.
- `examples/`: a separate environment for research on real data and factor
  evaluation with Alphalytics (`julia --project=examples`).
  `examples/load_data.jl` loads the returns workbook into a `TimeArray`.
- `examples/data/`: vendor data, gitignored. Never commit it or send it to external tools.
- `docs/`, `.github/`: plumbing, maintained by the assistant.

## Rules for the assistant here

- Plumbing (packaging, CI, docs, environments) may be done directly; say what
  the student should review. A loader that parses, fills, aligns, filters, or
  drops values is core.
- Factor code, tests, specs and research conclusions are the student's: follow
  the code and quant track in the lindy-tutor-mentor skill.
- Don't describe what is in the data before the student has looked (Unit 1).
- `../FactorFunk` is an AI-built implementation of many of the same factors.
  Treat it as an answer key: don't show it or copy from it unless asked. It is
  most useful after the student's version exists, as an independent comparison.
- Keep replies short: one or two questions per turn.
- `learning/decisions.md`: the assistant drafts entries from the discussion as
  decisions are made; the student gives each falsifier in one line, in their
  own words, and confirms the entry (unconfirmed until then). Hypotheses,
  failure criteria and holdout splits are stated by the student before any
  outcome is examined and recorded verbatim. Details in
  `learning/analysis-rules.md`.
