# Data loader for the examples. AI-written, and Core (it parses and fills values):
# logged as debt in learning/progress.md until audited (Unit 1.6).
# Run from the examples environment:
#
#     julia --project=examples
#     julia> include("examples/load_data.jl")
#     julia> R = load_returns()      # checked TimeArray, for computation
#     julia> d, ids, v = load_raw()  # raw pieces, for inspection when R fails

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
    load_raw(; refresh = false) -> (dates, ids, vals)

The returns workbook exactly as read, for inspection: `dates` is column A,
`ids` is the header row after A1, `vals` is everything else. Nothing is
converted, renamed or sorted, so junk cells such as `"N/A"` come back as they
are. Throws only if the file's structure can't be read (no 'Date' in A1).

The first call reads the Excel file (slow) and caches these raw pieces in
`examples/data/`; later calls read the cache. Pass `refresh = true` to rebuild it.
"""
function load_raw(; refresh::Bool = false)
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

    pieces = (raw[2:end, 1], header[2:end], raw[2:end, 2:end])
    serialize(CACHE_FILE, pieces)
    return pieces
end

"""
    load_returns(; refresh = false) -> TimeArray

The returns workbook as a `TimeArray`: one row per date, one column per security
identifier, values unchanged except that empty cells become `NaN`. No cleaning
and no unit conversion.

Built from `load_raw` on every call, so every check runs every time, cached or
not: dates must parse, ids must be unique, cells must be numbers or empty, and
`FactorZoo.check_timestamps` must pass. When one fails, use `load_raw()` to look.
"""
function load_returns(; refresh::Bool = false)
    raw_dates, raw_ids, raw_vals = load_raw(; refresh)

    dates = Date.(raw_dates)

    ids   = Symbol.(string.(raw_ids))
    allunique(ids) || error("duplicate ids")

    vals  = _cell.(raw_vals)
    ta = TimeArray(dates, vals, ids)

    return FactorZoo.check_timestamps(ta)
end
