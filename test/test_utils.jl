using FactorZoo: count_interior_gaps

@testset "count_interior_gaps" begin

    @test_throws MethodError count_interior_gaps([])

    @test count_interior_gaps(Float64[]) == 0
    @test count_interior_gaps([0.1, 0.2]) == 0
    @test count_interior_gaps([0.1, NaN, 0.2]) == 1
    @test count_interior_gaps([0.1, NaN, NaN, 0.2]) == 2
    @test count_interior_gaps([NaN, 0.1, 0.2, NaN]) == 0
    @test count_interior_gaps([NaN, NaN, NaN]) == 0
    @test count_interior_gaps([NaN, missing, NaN]) == 0
    @test count_interior_gaps([0.1, missing, 0.2]) == 1
    @test count_interior_gaps([0.1, missing, missing, 0.2]) == 2
    @test count_interior_gaps([missing, missing, missing]) == 0
    @test count_interior_gaps([missing, 0.1, 0.2, missing]) == 0
    @test count_interior_gaps([missing, 0.1, 0.2]) == 0
    @test count_interior_gaps([0.1, 0.2, missing]) == 0
    @test count_interior_gaps([0.1, NaN, missing, 0.2]) == 2

end