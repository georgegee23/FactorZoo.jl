
using Dates
using TimeSeries

dates_v = [Date(2021, 1, 31), 
    Date(2021, 2, 28), 
    Date(2021, 3, 31),
    Date(2021, 4, 30)]

ooo_dates = [Date(2021, 1, 31), Date(2021, 4, 30),
    Date(2021, 2, 28), 
    Date(2021, 3, 31)]

d_dates = [Date(2021, 1, 31),
    Date(2021, 2, 28), 
    Date(2021, 3, 31),
    Date(2021, 4, 30),
    Date(2021, 4, 30)]

allunique(dates_v) # true
allunique(ooo_dates) # true
allunique(d_dates) # false
issorted(dates_v) # true
issorted(ooo_dates) # false

ts = TimeArray(dates_v, rand(4))

function check_dates(ta::TimeArray{<:Any, <:Any, <:Any})

    dates = timestamp(ta)

    (length(dates) > 0) || throw(ArgumentError("Dates vector is empty"))
    allunique(dates) || throw(ArgumentError("Dates are not unique"))
    issorted(dates) || throw(ArgumentError("Dates are not sorted"))

    return ta
end

check_dates(ts)

dates = timestamp(ts)
(length(dates) > 0) 
allunique(dates) 
issorted(dates) 