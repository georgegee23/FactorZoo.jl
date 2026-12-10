# Helper Functions
const RealVec = AbstractVector{<:Union{Real, Missing}}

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


function returns_to_index(v::RealVec)

    return error("returns_to_index: not implemented yet")

end