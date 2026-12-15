"""
    FactorZoo

A library of stock factors, built one function at a time.

The conventions (input types, units, how gaps are handled, timing) are decided
as each factor is specified — see `learning/progress.md` — and recorded here
once settled.
"""
module FactorZoo

using TimeSeries, Dates

include("utils.jl")
# Factors are added here one at a time, each with its spec, docstring and tests.

end
