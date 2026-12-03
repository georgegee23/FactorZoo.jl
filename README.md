# FactorZoo.jl

A library of stock factors in Julia, built one function at a time.

The name nods to the "factor zoo": the hundreds of published factors, most of
which don't survive honest testing. Each factor here is specified, tested and
then evaluated with [Alphalytics.jl](https://github.com/georgegee23/Alphalytics.jl)
before it counts.

This is also a learning project: see [LEARN_BY_BUILDING.md](LEARN_BY_BUILDING.md)
for how it's being built, and [learning/](learning/) for the plan and progress.

## Status

No factors yet.

## Layout

| Folder | What's in it |
|---|---|
| `src/` | The package |
| `test/` | Tests |
| `examples/` | Research on real data and factor evaluation with Alphalytics (its own environment) |
| `examples/data/` | Vendor data, not tracked by git |
| `learning/` | Curriculum map, progress and notes |
| `docs/` | Documentation (Documenter.jl) |

## Running

Tests:

```julia
julia --project -e "using Pkg; Pkg.test()"
```

Examples:

```julia
julia --project=examples
julia> using Pkg; Pkg.instantiate()      # first time only
julia> include("examples/load_data.jl")
julia> R = load_returns()
```
