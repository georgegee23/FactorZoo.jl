# Data loader for the examples. AI-written, and Core (it parses and fills values):
# logged as debt in learning/progress.md until audited (Unit 1.6).
# Run from the examples environment:
#
#     julia --project=examples
#     julia> include("examples/load_data.jl")
#     julia> R = load_returns()

using XLSX, TimeSeries, Dates, Serialization
using FactorZoo

const DATA_DIR   = joinpath(@__DIR__, "data")
const XLSX_FILE  = joinpath(DATA_DIR, "202611RETURNS.xlsx")
const CACHE_FILE = joinpath(DATA_DIR, "returns_raw.jls")

# Empty cells become NaN; numbers become Float64; anything else is an error
# rather than being silently coerced.
_cell(x) = ismissing(x) ? NaN :
           x isa Real   ? Float64(x) :
           error("unexpected cell value $(repr(x)) in $(basename(XLSX_FILE))")

"""
    load_returns(; refresh = false) -> TimeArray

The returns workbook as it is: one row per date, one column per security
identifier (column header), values unchanged except that empty cells become
`NaN`. No cleaning and no unit conversion.

The first call reads the Excel file (slow) and caches the result in
`examples/data/`; later calls read the cache. Pass `refresh = true` to rebuild it.
"""
function load_returns(; refresh::Bool = false)
    if !refresh && isfile(CACHE_FILE) && mtime(CACHE_FILE) >= mtime(XLSX_FILE) &&
    mtime(CACHE_FILE) >= mtime(@__FILE__)
        try
            return deserialize(CACHE_FILE)
        catch err   # caches don't survive some Julia upgrades; rebuild instead
            @warn "Could not read cache, rebuilding from Excel" exception = err
        end
    end
    raw = XLSX.readxlsx(XLSX_FILE)["Values"][:]      # Matrix{Any}; row 1 is the header
    header = raw[1, :]
    header[1] == "Date" || error("expected 'Date' in cell A1, found $(repr(header[1]))")
    
    dates = Date.(raw[2:end, 1])
    
    ids   = Symbol.(string.(header[2:end]))
    allunique(ids) || error("duplicate ids")
    
    vals  = _cell.(raw[2:end, 2:end])
    ta = TimeArray(dates, vals, ids)

    ta = FactorZoo.check_timestamps(ta)
    
    serialize(CACHE_FILE, ta)
    return ta
end
