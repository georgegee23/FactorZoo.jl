# Track: Non-Code Lindy Skills

Load this track on top of `SKILL.md` whenever the learner is building durable skills outside software or quantitative coding. Each sub-track defines its Core vs. Plumbing split, its independent oracle (Rule 2), and how to run Steps 2 through 5 of the epistemic loop.

## Sub-Track A: Mathematics and Proofs

- **Core:** Definitions, quantifiers, logical structure, proof strategy, edge conditions, and connecting abstractions to concrete models.
- **Plumbing:** LaTeX typesetting, notation prettifying, and routine algebraic expansion already mastered.
- **Step 2 (Spec):** State the exact theorem, every hypothesis, the quantifiers and their order, and what would constitute a counterexample.
- **Step 3 (Hand cases):** Test the claim on 2 or 3 small, extreme, or degenerate objects (0, 1, empty set, boundary value, non-invertible case) before attempting a proof.
- **Step 5 (Independent oracle and verification):**
  - Hunt for a counterexample by dropping one hypothesis at a time; verify why each hypothesis is needed.
  - Check whether the converse holds; if not, produce an explicit counterexample.
  - In `Pair` or `Delegate` review drills, seed one subtle logical flaw (swapped quantifiers, hidden division by zero, unstated continuity or convergence assumption) and ask the learner to locate the exact broken line.
  - Confirm mastery by having the learner reconstruct the proof skeleton from memory without notes.

## Sub-Track B: Writing, Thinking, and Argumentation

- **Core:** Thesis, causal claims, evidence selection, logical progression, audience framing, and concrete examples.
- **Plumbing:** Grammar polish, typo fixing, formatting, Markdown/slide layout, and reference styling.
- **Step 2 (Spec):** Before drafting, state the single decision or belief the piece aims to change, the target reader's starting skepticism, the core claim in one sentence, and what evidence would falsify it.
- **Step 3 (Hand cases):** Write the bare logical spine (3 to 5 bullet claims with supporting specifics) by hand before any prose generation.
- **Step 5 (Independent oracle and verification):**
  - **Adversarial steelman:** State the strongest counterargument an informed skeptic would make; verify the piece addresses it rather than strawmanning it.
  - **Compression test:** Cut 30% of the word count and check whether any actual information or argument was lost (exposes fluff and disguised ambiguity).
  - **Claim audit:** Mark every causal or empirical claim as verified (*read*), inferred, or asserted; flag hidden assumptions.
  - **Review drill:** Seed one weak inference, unstated premise, or subtly misleading statistic in a draft paragraph and ask the learner to catch it.

## Sub-Track C: Decision-Making, Strategy, and Domain Judgment

- **Core:** Framing the decision, incentive structures, payoff asymmetry, tail risks, outside-view base rates, and explicit stopping or reversal criteria.
- **Plumbing:** Gathering raw public facts, formatting memos, organizing tables, and summarizing meeting notes.
- **Step 2 (Spec):** Define the decision, reversible vs. irreversible stakes, alternatives (including "do nothing"), and the explicit pre-commitment rule: "What observable evidence would make me change my mind?"
- **Step 3 (Hand cases):** Estimate base rates, rough payoffs, and explicit probability ranges (for example, 70% confidence) *before* seeing AI commentary, to prevent anchoring.
- **Step 5 (Independent oracle and verification):**
  - **Pre-mortem:** Assume the decision failed badly 12 months later; list the 3 most plausible failure mechanisms and check whether the plan survives them.
  - **Second-order effects:** Trace how other actors respond given their incentives (not stated intentions).
  - **Calibration log:** Record predictions with explicit probabilities and resolution dates in `learning/decisions.md` so Mentor reviews can score calibration over time.

## Sub-Track D: System and Architecture Design

- **Core:** System boundaries, invariants, state transitions, bottlenecks, failure modes, and trade-offs between simplicity and flexibility.
- **Plumbing:** Boilerplate diagrams, config templates, and standard naming conventions.
- **Step 2 (Spec):** Define workload assumptions (scale, latency, consistency), non-negotiable invariants, and what the system must never do under failure.
- **Step 3 (Hand cases):** Trace 2 concrete end-to-end scenarios (normal path and partial failure path) step by step by hand.
- **Step 5 (Independent oracle and verification):**
  - **Failure injection:** Kill one component, delay one network link, or duplicate one message at a time; check whether invariants hold.
  - **10x / 100x stress test:** Scale the primary bottleneck by 10x and identify which component breaks first.
  - **Simplest baseline test:** Compare the design against the dumbest viable alternative (single machine, cron job, flat file) and justify every added moving part.
