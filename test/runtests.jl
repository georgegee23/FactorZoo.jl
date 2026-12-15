using FactorZoo
using Test, Dates, TimeSeries

@testset "FactorZoo.jl" begin
    # One testset per factor, starting with the hand-computed examples
    # written before the code.
    include("test_utils.jl")
end
