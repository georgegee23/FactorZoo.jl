using FactorZoo: count_interior_gaps, check_timestamps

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

@testset "check_timestamps" begin

    valid = [Date(2021, 1, 31), 
    Date(2021, 2, 28), 
    Date(2021, 3, 31),
    Date(2021, 4, 30)]
    
    duplicates = [Date(2021, 1, 31), 
    Date(2021, 2, 28), 
    Date(2021, 4, 30),
    Date(2021, 4, 30)]

    unordered = [Date(2021, 1, 31), 
    Date(2021, 4, 30),
    Date(2021, 2, 28), 
    Date(2021, 3, 31)]

    values = rand(4)

    ts_valid = TimeArray(valid, values, unchecked=true)
    ts_duplicates = TimeArray(duplicates, values, unchecked=true)
    ts_unordered = TimeArray(unordered, values, unchecked=true)
    ts_empty = TimeArray(Date[], Float64[], unchecked=true)

    @test check_timestamps(ts_valid) === ts_valid
    @test_throws ArgumentError check_timestamps(ts_empty)
    @test_throws ArgumentError check_timestamps(ts_unordered)
    @test_throws ArgumentError check_timestamps(ts_duplicates)

end