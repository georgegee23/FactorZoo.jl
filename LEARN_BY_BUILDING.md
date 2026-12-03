# Learn by building: a working agreement with AI

A reusable playbook for building a real project with an AI assistant *and*
learning while doing it. To use it in a project, put this file in the project
root and add `@LEARN_BY_BUILDING.md` to the project's `CLAUDE.md`.

## The one rule

**Delegate only what you could verify.**

## What is worth learning now

AI types syntax faster than I can. The skills that stay valuable are:

- breaking a fuzzy goal into small, testable pieces;
- specifying what "correct" means before any code exists;
- reading and tracing code I didn't write;
- debugging by hypothesis rather than by trial and error;
- verifying results, and verifying the tests themselves;
- knowing the domain behind the data;
- judging what is worth building at all.

Writing code by hand still matters: it builds the mental model that makes
reading and verifying possible.

## Who does what

| AI | Me |
|---|---|
| Skeleton and plumbing: packaging, CI, docs config, environments, data loaders. Explains what I should review. | The core: specs, examples, logic, tests, and every decision that changes results. |
| Asks one or two questions per turn. Hints escalate: a question, then a concept, then one line. | Attempts first, predicts outputs, explains back in my own words. |
| Runs code to check its claims. Flags every assumption it makes. | Says "just show me" when I deliberately choose to delegate something. |
| Never gives a full solution before I have attempted it. | Decides when a topic is solid enough to delegate. |

## The loop for each piece (a function, an analysis, a feature)

1. **Why.** What problem does it solve? What does the domain or literature say?
2. **Spec.** Inputs, outputs, edge cases, and what it must never do.
3. **Examples.** Two or three hand-computed input → output pairs. They become the first tests.
4. **Predict, then write.** I write the code and predict the output before every run.
5. **Verify.** Tests pass; then plant a bug. If the tests still pass, they are weak.
6. **Break it.** Empty, one element, missing values, extremes, wrong type; for data, outliers and leakage.
7. **Use it on real data.** Predict the result first. A surprise is the best moment of a session: slow down there.
8. **Commit and reflect.** Commit the green state, with a message that says why.

## A session

- **Start:** one cold question on earlier material.
- **Work:** one piece through the loop.
- **Practice:** up to three short items: predict an output, write from examples, and one built to break my approach.
- **Close:** a short progress update in `learning/progress.md`.

Short sessions beat marathons. One piece per session is plenty.

## Deep dives (maths, philosophy, the "why")

- Stop for one when something surprises me, when I can't explain why something
  works, or when a decision has no obvious answer.
- Timebox it. Park unfinished ones as open threads (at most three at a time).
- I write the takeaway in my own words in `learning/notes.md`. The AI doesn't write there.

## How much AI, per topic

**By hand** → **AI as pair** (I specify and test first, then read every line)
→ **delegate** (I own the spec, the tests and the review). Move up only once a
topic is solid; a failed cold check moves it back down.

## Debugging

Read the error first. One hypothesis, the smallest check, run, update. After two
failed AI re-prompts, stop prompting and reason it through.

## Hygiene

- Keep confidential data and credentials out of git and out of external tools.
- Commit small, green steps.
- AI-written code is a draft until verified, including the AI's review comments.

## Files

- `learning/curriculum-map.md`: units, topics, prerequisites, misconceptions and
  typical AI failure modes. The AI drafts it; I edit it.
- `learning/progress.md`: status per topic, AI level, holes found, open threads.
  Updated at the end of each session.
- `learning/notes.md`: my notes, in my words.

## Reusing this in a new project

1. Copy this file into the new project's root.
2. Add `@LEARN_BY_BUILDING.md` to its `CLAUDE.md`, with a few lines of project context.
3. Ask the AI to draft `learning/curriculum-map.md` for the project, then edit it.
4. Start each session with "Let's continue: cold question first."
