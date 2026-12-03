# FactorZoo: curriculum map

**Goal:** build FactorZoo.jl one factor at a time, own every line of it, and
evaluate each factor with Alphalytics on the weekly returns data in `examples/data/`.

**Learner:** quant researcher and Julia package author (Alphalytics,
TimeSeriesFunk, DataFramesFunk). Julia syntax is not the bottleneck; the focus
is specifying, verifying, knowing the data, and evaluating factors honestly.

**Topic types.** *Anchor*: the full loop (intuition → trace → build by hand →
break → check on simulated data → audit an AI-style version with a realistic
flaw). *Tool*: intuition, one trace, one hand-written use, one break test; then
it can be delegated.

Units 6 onward can be taken in any order once Unit 5 is done.

---

## Unit 0: Workflow (place first)

| Topic | Type | Mental model |
|---|---|---|
| 0.1 Environments: package, `examples/`, `docs/`; `develop` and `[sources]` | Tool | Each `Project.toml` is its own world: code sees only the packages listed in the active one, plus the standard library. |
| 0.2 The Revise loop and running tests | Tool | Revise patches the loaded code when files change: function bodies, and struct definitions on Julia ≥ 1.12 (verified: Julia 1.13 + Revise 3.18). Changed `const` values are not re-applied; restart for those. |
| 0.3 Git in small, green steps | Tool | A commit is a checkpoint to return to; commit only states where the tests pass. |
| 0.4 Reading Julia errors | Tool | A `MethodError` means no method matches these argument types; compare the types it prints with the candidates listed. |

**Placement probes:** which environment a `using` resolves from; reading a
`MethodError` and naming the fix; something Revise can't reload; what to
commit and what to ignore.
**Misconceptions:** example-only dependencies belong in the package's
`Project.toml`; a package's `Manifest.toml` should be committed.
**AI failure modes:** adds dependencies to the wrong environment; `Pkg.add`s an
unregistered package by name; invents Pkg functions.

## Unit 1: Know your data (Anchor)

Needs: 0.1

| Topic | Mental model |
|---|---|
| 1.1 Shape, frequency, timestamps | A row is a moment in time; know exactly which moment (which day, which close). |
| 1.2 Units and scale | The same number means different things in different units; anchor it with one value you can check independently. |
| 1.3 What a missing value means | A gap is information: not yet listed, delisted, halted, or a data error. Each needs different treatment. |
| 1.4 Suspicious values: zeros, extremes, stale runs | A value can look valid and still be wrong; plausibility checks find it. |
| 1.5 Identifiers and survivorship | A universe chosen with hindsight leaks the future into every backtest. |
| 1.6 Audit the AI-written loader (`examples/load_data.jl`) | Code that runs without errors is not yet code you trust. |

**Placement probes:** predict a summary statistic before computing it; explain
how a gap could come from the loader rather than the vendor; name one way a
universe can carry survivorship bias.
**Misconceptions:** a missing return is a zero return; the vendor already
cleaned it; if it loads, it's right.
**AI failure modes:** silently coerces odd cells to `NaN` or 0; assumes returns
are decimals; forward-fills without saying so; drops columns that have gaps.
**Deep dives:** Tukey (look before you model); what a "return" includes
(dividends, splits, delisting returns).

## Unit 2: The first factor, momentum (Anchor)

Needs: 1.1–1.3

| Topic | Mental model |
|---|---|
| 2.1 Why momentum might exist | A factor is a hypothesis about which stocks will outperform, written as a function. |
| 2.2 Writing the spec | The spec defines "correct" before code exists, including what the function must never do (use the future). |
| 2.3 Compounding and log returns (maths) | Returns multiply over time; log returns add. |
| 2.4 Examples before code | Hand-computed cases are the first tests and the clearest spec. |
| 2.5 Implement for one series | Write the maths once, for a vector. |
| 2.6 Test, then test the tests | Plant a bug; a test that can't fail proves nothing. |

**Placement probes:** compound a few returns by hand; state the window of a
12-1 factor in weeks; predict an output's warm-up length.
**Misconceptions:** summing simple returns gives the compound return; "a
lookback of 52" means 52 prices; off-by-one in the skip.
**AI failure modes:** off-by-one windows; percent vs decimal; the skip window
quietly includes the current period; `NaN` handling changed without notice.
**Deep dives:** why skip the most recent month; arithmetic vs geometric means.

## Unit 3: Verification (Anchor)

Needs: 2.6

| Topic | Mental model |
|---|---|
| 3.1 Reference implementations | Two independent implementations that agree are evidence; one implementation checked against itself is not. |
| 3.2 Mutation testing by hand | A test suite is only as good as the bugs it catches. |
| 3.3 Simulated data with a known answer | If you built the truth into the data, you can check that the method recovers it. |
| 3.4 Properties and invariants | Some truths hold for every input (scaling, column order); test those, not just examples. |
| 3.5 Audit an AI-written factor with a realistic flaw | Review means finding what's wrong, not confirming what looks right. |

**Placement probes:** spot a circular test; design a check whose answer you know in advance.
**Misconceptions:** tests pass, so it's correct; high coverage means verified.
**AI failure modes:** tests that restate the implementation; expected values
copied from the code's own output (circular).
**Deep dives:** Popper (tests can falsify, never prove); committing to a
prediction before running.

## Unit 4: From one stock to a universe

Needs: 2.5

| Topic | Type | Mental model |
|---|---|---|
| 4.1 Matrices and `TimeArray`s; one column per stock | Tool | The panel is just many series side by side, sharing one time axis. |
| 4.2 One function, many input shapes (multiple dispatch, API design) | Anchor | Write the maths once for a vector; dispatch adapts it to containers. |
| 4.3 Performance basics: allocations, type stability, threads | Tool | Measure before optimising; the bottleneck is rarely where you'd guess. |
| 4.4 Generating repetitive methods (`@eval` loops) | Tool | Metaprogramming is worth it only when the repetition is real and the generated code stays readable. |

**Placement probes:** predict which method dispatch picks; find the allocation in a loop.
**Misconceptions:** vectorised is always faster in Julia; threads speed everything up.
**AI failure modes:** type-unstable code; premature optimisation; unreadable macros.

## Unit 5: Evaluating a factor with Alphalytics (Anchor)

Needs: Units 1–2

| Topic | Mental model |
|---|---|
| 5.1 Timing and alignment | A factor may use only information available before the return it is meant to predict. |
| 5.2 Information coefficient (maths: rank correlation) | Per-date rank correlation between factor and future return; its average and its stability both matter. |
| 5.3 Quantile portfolios, spread, turnover | A signal you can't trade cheaply is a weaker signal. |
| 5.4 Decay | How many periods ahead the signal keeps predicting. |
| 5.5 Significance and the factor zoo | With enough tries, something always looks significant. |
| 5.6 Writing up a factor | Result, limits, and what would make me believe the opposite. |

**Placement probes:** say which way to shift returns for a forward IC; read an
IC series and judge its stability.
**Misconceptions:** high in-sample IC means profitable; t > 2 is enough; shifting in the wrong direction.
**AI failure modes:** look-ahead through mis-shifted returns; overstated
significance; ignoring autocorrelation in the IC series; mixing units.
**Deep dives:** Harvey, Liu & Zhu (the factor zoo and t > 3); Goodhart's law; is
a factor a risk premium or a mispricing?

## Unit 6: The volatility family (Anchor)

| Topic | Mental model |
|---|---|
| 6.1 Rolling standard deviation; annualising weekly data | Variance scales with time (under independence), so volatility scales with its square root. |
| 6.2 Numerical stability (maths) | Subtracting two large, nearly equal numbers destroys precision. |
| 6.3 The low-volatility anomaly | Riskier stocks have not reliably earned more; why might that be? |
| 6.4 Downside deviation, EWMA | Different questions about risk need different estimators. |

**AI failure modes:** the naive sum-of-squares variance; the wrong annualisation
factor for weekly data; population vs sample standard deviation.

## Unit 7: Market-relative factors (Anchor)

| Topic | Mental model |
|---|---|
| 7.1 Building a market proxy from the universe | The benchmark is a modelling choice; its construction can leak the future. |
| 7.2 Rolling beta = cov / var (maths: OLS geometry) | Beta is a projection of the stock onto the market. |
| 7.3 Idiosyncratic volatility | What is left after removing the market. |
| 7.4 Betting against beta; the idiosyncratic-volatility puzzle | Anomalies are tests of a theory. |

**AI failure modes:** benchmark built from future constituents; misaligned dates; intercept omitted.

## Unit 8: Path-dependent factors (Anchor)

| Topic | Mental model |
|---|---|
| 8.1 Rebuilding a return index from returns | Levels can be recovered from returns up to a constant; gaps break the chain. |
| 8.2 The 52-week high (George & Hwang) | Anchoring: investors judge prices relative to a reference point. |
| 8.3 Drawdown, maximum weekly return (lottery), skewness | The path matters, not only the endpoints. |

**Misconceptions:** an index rebuilt from total returns equals the price.

## Unit 9: Combining factors (Anchor)

| Topic | Mental model |
|---|---|
| 9.1 Cross-sectional z-scores, winsorising, ranks | Put factors on a common scale before combining them. |
| 9.2 Composites, factor correlation, orthogonalisation | Two factors that measure the same thing are one factor counted twice. |
| 9.3 Overfitting and out-of-sample discipline | Every choice made after looking at results spends out-of-sample credibility. |

## Unit 10: Directing AI (woven through; capstone)

| Topic | Mental model |
|---|---|
| 10.1 Spec-it | A spec precise enough that an AI implements it correctly the first time. |
| 10.2 The delegation ladder | By hand → pair → delegate, per topic, earned by evidence. |
| 10.3 Capstone | Pick a factor from the literature: spec → tests → AI implements → you audit → evaluate → write up. |
