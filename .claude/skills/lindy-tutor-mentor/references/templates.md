# Tracking File Templates

Keep tracking files compact and consistent across sessions and tools. Initialize only `learning/curriculum-map.md` and `learning/progress.md` during Phase 0. Lazy-initialize `learning/decisions.md`, `learning/analysis-rules.md`, `learning/notes.md`, and `learning/essays/` only when first needed.

## 1. `learning/curriculum-map.md`

Drafted by the AI, edited by the learner. Store placement probes only (questions that reveal understanding), with no worked examples and no answers.

```markdown
# Curriculum Map: <Project or Skill>

Track: <code-quant | math-proofs | writing-arguments | decisions-strategy | system-design>
Goal: <What durable capability this builds>
Lindy core: <3 to 5 principles that endure 10+ years>
Perishable plumbing (delegate early): <Tooling/syntax not worth hand-drilling>

## Unit 1: <Unit Name>

### Topic: <Topic Name>
- Core idea (Build route required): <yes | no>
- Prerequisites: <list or none>
- Target misconceptions: <1 to 2 common wrong mental models>
- Typical AI failure modes: <1 to 2 ways AI silently gets this wrong>
- Placement probes:
  - <Probe 1: question only, no answer>
  - <Probe 2: question only, no answer>
```

## 2. `learning/progress.md`

Drafted by the AI at session close, reviewed and corrected by the learner. Keep the last 5 sessions in full; roll older sessions into the summary block.

```markdown
# Progress: <Project or Skill>

Sessions since last Mentor review: <0 to 5>

## Scoreboard
- Cold questions passed: <X/Y>
- Predictions right: <X/Y>
- Review drills caught: <X/Y>

## Topics

| Topic | Status (Date) | AI Level | Route | Next Decay Check | Probes Used (angles only) |
|---|---|---|---|---|---|
| <Name> | in progress (YYYY-MM-DD) | By hand | Build | - | <e.g., empty input; sign flip> |

## Open Holes
- <Topic>: <Exact wrong belief> (opened YYYY-MM-DD)

## Open Debts (Max 3)
- <Piece>: <Reason for Ship mode; steps 2, 3, 5 pending> (opened YYYY-MM-DD)

## Open Deep-Dive Threads (Max 3)
- <Question> (opened YYYY-MM-DD)

## Next Step
- Piece: <Exact next piece>
- Mode: <Sprint | Full | Mentor review>

## Recent Sessions (Keep Last 5)
- **YYYY-MM-DD** | Piece: <name> | Cold Q: <pass/fail> | Max hint: <none/L1/L2/L3> | Predictions: <X/Y> | Note: <1 sentence>

## Rolled Summary (Older Sessions)
- <Concise summary of prior units and recurring error patterns>
```

## 3. `learning/decisions.md`

Written by the learner; the AI may append trial counts. Log any choice that changes numbers, conclusions, architecture, or criteria.

```markdown
# Decisions Log

## Profiling Passes (Structure Only, No Outcomes)
- YYYY-MM-DD | Dataset: <name> | Looked at: <shape, frequency, gaps, ...>

## Holdout and Split Commitments (Record After Profiling, Before Any Outcome Is Examined)
- YYYY-MM-DD | Dataset: <name> | Split rule: <exact rule> | Holdout untouched: yes

## Hypotheses (Record Before Looking)
- YYYY-MM-DD | Hypothesis: <claim> | Metric: <name> | Baseline: <name> | Fails if: <result>

## Trial Counts (Every Variant, Including Explore Runs)
- YYYY-MM-DD | Topic: <name> | Trials run: <N> | Training data only: <yes | no>

## Results-Changing Decisions
- **YYYY-MM-DD | <Decision Title>**
  - Choice: <What was chosen>
  - Alternatives considered: <What was rejected>
  - Reason and falsifier: <Why, and what evidence would reverse this choice>
```

## 4. `learning/analysis-rules.md`

Do not write this file from scratch. Copy `references/analysis-rules.md` to `learning/analysis-rules.md` when a project first touches real data. The learner then edits the domain checklists.
