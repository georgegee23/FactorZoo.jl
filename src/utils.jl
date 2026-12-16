# Helper Functions
const RealVec = AbstractVector{<:Union{Real, Missing}}

"""
    check_timestamps(ta) -> TimeArray

The function checks if the timestamps in a TimeArray are valid.

TimeArray timestamps are valid if they are unique, ordered, and exist. 

The function returns the ta if checks pass. It throws an ArgumentError otherwise under the three conditions. It checks order even though the constructor normally sorts in case the ta is unchecked argument is set to true: TimeArray(...; unchecked=true).

# Examples
```jldoctest
julia> ok = TimeArray([Date(2021, 1, 31), Date(2021, 2, 28)], [1.0, 2.0]);

julia> FactorZoo.check_timestamps(ok) === ok
true

julia> dup = TimeArray([Date(2021, 1, 31), Date(2021, 1, 31)], [1.0, 2.0]);

julia> FactorZoo.check_timestamps(dup)
ERROR: ArgumentError: Duplicate timestamps
Stacktrace:
[...]
```
"""
function check_timestamps(ta::TimeArray)

    dates = timestamp(ta)

    (length(dates) > 0) || throw(ArgumentError("Timestamps vector is empty"))
    allunique(dates) || throw(ArgumentError("Duplicate timestamps"))
    issorted(dates) || throw(ArgumentError("Timestamps are not in order"))

    return ta
end


"""
    count_interior_gaps(v) -> Int

The function returns the number of interior NaN and/or missing values.

Interior NaN values are those that sit between non-gap values in a vector. Also, leading or trailing gaps are ignored since they could be due to late start of the series or early ending. An all-NaN/all-missing vector produces a zero count since it never had any valid values. 

# Examples
```jldoctest
julia> FactorZoo.count_interior_gaps([0.1, NaN, 0.2])
1
julia> FactorZoo.count_interior_gaps([0.1, NaN, missing, 0.2])
2
julia> FactorZoo.count_interior_gaps([missing, NaN, missing])
0
```

"""
function count_interior_gaps(v::RealVec)

    isgap(x) = ismissing(x) || isnan(x)
    first_idx = findfirst(!isgap, v)
    
   if first_idx === nothing
        return 0
    end
    
    last_idx = findlast(!isgap,v)

    n_gaps = count(isgap, @view(v[first_idx:last_idx]))

    return n_gaps
  
end

"""
    return_to_index(v) --> v

    The function take in a TimeArray of returns and outputs a TimeArray containing the index values.

    Returns are expected to be in decimal format 0.05 not 5. 


    
"""
function returns_to_index(v::RealVec)

    return error("returns_to_index: not implemented yet")

end
