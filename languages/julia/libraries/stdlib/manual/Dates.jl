using Dates

"""
Construct a DateTime type by parts. Arguments must be convertible to Int64.
"""
DateTime(y, [m, d, h, mi, s, ms])::DateTime

"""
Construct a DateTime type by Period type parts. Arguments may be in any order. DateTime parts not provided will default to the value of Dates.default(period).
"""
DateTime(periods::Period...)::DateTime

"""
Create a DateTime through the adjuster API. The starting point will be constructed from the provided y, m, d... arguments, and will be adjusted until f::Function returns true. The step size in adjusting can be provided manually through the step keyword. limit provides a limit to the max number of iterations the adjustment API will pursue before throwing an error (in the case that f::Function is never satisfied).
"""
DateTime(f::Function, y[, m, d, h, mi, s]; step=Day(1), limit=10000)::DateTime

"""
Convert a Date to a DateTime. The hour, minute, second, and millisecond parts of the new DateTime are assumed to be zero.
"""
DateTime(dt::Date)::Any

"""
Construct a DateTime by parsing the dt date time string following the pattern given in the format string (see DateFormat for syntax).
"""
DateTime(dt::AbstractString, format::AbstractString; locale="english")::Any

"""
Construct a string by using a TimeType object and applying the provided format. The following character codes can be used to construct the format string:
"""
format(dt::TimeType, format::AbstractString; locale="english")::AbstractString

"""
Construct a date formatting object that can be used for parsing date strings or formatting a date object as a string. The following character codes can be used to construct the format string:
"""
DateFormat(format::AbstractString, locale="english")::Any

"""
Construct a DateTime by parsing the dt date time string following the pattern given in the DateFormat object, or dateformat"yyyy-mm-dd\THH:MM:SS.s" if omitted.
"""
DateTime(dt::AbstractString, df::DateFormat=ISODateTimeFormat)::Any

"""
Construct a Date type by parts. Arguments must be convertible to Int64.
"""
Date(y, [m, d])::Date

"""
Construct a Date type by Period type parts. Arguments may be in any order. Date parts not provided will default to the value of Dates.default(period).
"""
Date(period::Period...)::Date

"""
Create a Date through the adjuster API. The starting point will be constructed from the provided y, m, d arguments, and will be adjusted until f::Function returns true. The step size in adjusting can be provided manually through the step keyword. limit provides a limit to the max number of iterations the adjustment API will pursue before throwing an error (given that f::Function is never satisfied).
"""
Date(f::Function, y[, m, d]; step=Day(1), limit=10000)::Date

"""
Convert a DateTime to a Date. The hour, minute, second, and millisecond parts of the DateTime are truncated, so only the year, month and day parts are used in construction.
"""
Date(dt::DateTime)::Any

"""
Construct a Date by parsing the d date string following the pattern given in the format string (see DateFormat for syntax).
"""
Date(d::AbstractString, format::AbstractString; locale="english")::Any

"""
Construct a Date by parsing the d date string following the pattern given in the DateFormat object, or dateformat"yyyy-mm-dd" if omitted.
"""
Date(d::AbstractString, df::DateFormat=ISODateFormat)::Any

"""
Construct a Time type by parts. Arguments must be convertible to Int64.
"""
Time(h, [mi, s, ms, us, ns])::Time

"""
Construct a Time type by Period type parts. Arguments may be in any order. Time parts not provided will default to the value of Dates.default(period).
"""
Time(period::TimePeriod...)::Time

"""
Create a Time through the adjuster API. 
"""
Time(f::Function, h, mi=0; step::Period=Second(1), limit::Int=10000)::Any

"""
Create a Time through the adjuster API. 
"""
Time(f::Function, h, mi, s; step::Period=Millisecond(1), limit::Int=10000)::Any

"""
Create a Time through the adjuster API. 
"""
Time(f::Function, h, mi, s, ms; step::Period=Microsecond(1), limit::Int=10000)::Any

"""
Create a Time through the adjuster API. 
"""
Time(f::Function, h, mi, s, ms, us; step::Period=Nanosecond(1), limit::Int=10000)::Any

"""
Convert a DateTime to a Time. The hour, minute, second, and millisecond parts of the DateTime are used to create the new Time. Microsecond and nanoseconds are zero by default.
"""
Time(dt::DateTime)::Any

"""
Construct a Time by parsing the t time string following the pattern given in the format string (see DateFormat for syntax).
"""
Time(t::AbstractString, format::AbstractString; locale="english")::Any

"""
Construct a Time by parsing the t date time string following the pattern given in the DateFormat object, or dateformat"HH:MM:SS.s" if omitted.
"""
Time(t::AbstractString, df::DateFormat=ISOTimeFormat)::Any

"""
Return a DateTime corresponding to the user's system time including the system timezone locale.
"""
now()::DateTime

"""
Return a DateTime corresponding to the user's system time as UTC/GMT. For other time zones, see the TimeZones.jl package.
"""
now(::Type{UTC})::DateTime

"""
The year of a Date or DateTime as an Int64.
"""
year(dt::TimeType)::Int64

"""
The month of a Date or DateTime as an Int64.
"""
month(dt::TimeType)::Int64

"""
Return the ISO week date of a Date or DateTime as an Int64. Note that the first week of a year is the week that contains the first Thursday of the year, which can result in dates prior to January 4th being in the last week of the previous year. For example, week(Date(2005, 1, 1)) is the 53rd week of 2004.
"""
week(dt::TimeType)::Int64

"""
The day of month of a Date or DateTime as an Int64.
"""
day(dt::TimeType)::Int64

"""
The hour of day of a DateTime as an Int64.
"""
hour(dt::DateTime)::Int64

"""
The minute of a DateTime as an Int64.
"""
minute(dt::DateTime)::Int64

"""
The second of a DateTime as an Int64.
"""
second(dt::DateTime)::Int64

"""
The millisecond of a DateTime as an Int64.
"""
millisecond(dt::DateTime)::Int64

"""
The microsecond of a Time as an Int64.
"""
microsecond(t::Time)::Int64

"""
The nanosecond of a Time as an Int64.
"""
nanosecond(t::Time)::Int64

"""
Construct a Year object with the given v value. Input must be losslessly convertible to an Int64.
"""
Year(v)::Any

"""
Construct a Month object with the given v value. Input must be losslessly convertible to an Int64.
"""
Month(v)::Any

"""
Construct a Week object with the given v value. Input must be losslessly convertible to an Int64.
"""
Week(v)::Any

"""
Construct a Day object with the given v value. Input must be losslessly convertible to an Int64.
"""
Day(v)::Any

"""
The hour part of a DateTime as a Hour.
"""
Hour(dt::DateTime)::Any

"""
The minute part of a DateTime as a Minute.
"""
Minute(dt::DateTime)::Any

"""
The second part of a DateTime as a Second.
"""
Second(dt::DateTime)::Any

"""
The millisecond part of a DateTime as a Millisecond.
"""
Millisecond(dt::DateTime)::Any

"""
The microsecond part of a Time as a Microsecond.
"""
Microsecond(dt::Time)::Any

"""
The nanosecond part of a Time as a Nanosecond.
"""
Nanosecond(dt::Time)::Any

"""
Simultaneously return the year and month parts of a Date or DateTime.
"""
yearmonth(dt::TimeType)::(Int64, Int64)

"""
Simultaneously return the month and day parts of a Date or DateTime.
"""
monthday(dt::TimeType)::(Int64, Int64)

"""
Simultaneously return the year, month and day parts of a Date or DateTime.
"""
yearmonthday(dt::TimeType)::(Int64, Int64, Int64)

"""
Return the full day name corresponding to the day of the week of the Date or DateTime in the given locale. Also accepts Integer.
"""
dayname(dt::TimeType; locale="english")::String

"""
Return the full day name corresponding to the day of the week of the Date or DateTime in the given locale. Also accepts Integer.
"""
dayname(day::Integer; locale="english")::String

"""
Return the abbreviated name corresponding to the day of the week of the Date or DateTime in the given locale. Also accepts Integer.
"""
dayabbr(dt::TimeType; locale="english")::String

"""
Return the abbreviated name corresponding to the day of the week of the Date or DateTime in the given locale. Also accepts Integer.
"""
dayabbr(day::Integer; locale="english")::String

"""
Return the day of the week as an Int64 with 1 = Monday, 2 = Tuesday, etc..
"""
dayofweek(dt::TimeType)::Int64

"""
The day of month of a Date or DateTime as an Int64.
"""
dayofmonth(dt::TimeType)::Int64

"""
For the day of week of dt, return which number it is in dt's month. So if the day of the week of dt is Monday, then 1 = First Monday of the month, 2 = Second Monday of the month, etc. In the range 1:5.
"""
dayofweekofmonth(dt::TimeType)::Int

"""
For the day of week of dt, return the total number of that day of the week in dt's month. Returns 4 or 5. Useful in temporal expressions for specifying the last day of a week in a month by including dayofweekofmonth(dt) == daysofweekinmonth(dt) in the adjuster function.
"""
daysofweekinmonth(dt::TimeType)::Int

"""
Return the full name of the month of the Date or DateTime or Integer in the given locale.
"""
monthname(dt::TimeType; locale="english")::String

"""
Return the full name of the month of the Date or DateTime or Integer in the given locale.
"""
monthname(month::Integer, locale="english")::String

"""
Return the abbreviated month name of the Date or DateTime or Integer in the given locale.
"""
monthabbr(dt::TimeType; locale="english")::String

"""
Return the abbreviated month name of the Date or DateTime or Integer in the given locale.
"""
monthabbr(month::Integer, locale="english")::String

"""
Return the number of days in the month of dt. Value will be 28, 29, 30, or 31.
"""
daysinmonth(dt::TimeType)::Int

"""
Return true if the year of dt is a leap year.
"""
isleapyear(dt::TimeType)::Bool

"""
Return the day of the year for dt with January 1st being day 1.
"""
dayofyear(dt::TimeType)::Int

"""
Return 366 if the year of dt is a leap year, otherwise return 365.
"""
daysinyear(dt::TimeType)::Int

"""
Return the quarter that dt resides in. Range of value is 1:4.
"""
quarterofyear(dt::TimeType)::Int

"""
Return the day of the current quarter of dt. Range of value is 1:92.
"""
dayofquarter(dt::TimeType)::Int

"""
Adjusts dt to the Monday of its week.
"""
firstdayofweek(dt::TimeType)::TimeType

"""
Adjusts dt to the Sunday of its week.
"""
lastdayofweek(dt::TimeType)::TimeType

"""
Adjusts dt to the first day of its month.
"""
firstdayofmonth(dt::TimeType)::TimeType

"""
Adjusts dt to the last day of its month.
"""
lastdayofmonth(dt::TimeType)::TimeType

"""
Adjusts dt to the first day of its year.
"""
firstdayofyear(dt::TimeType)::TimeType

"""
Adjusts dt to the last day of its year.
"""
lastdayofyear(dt::TimeType)::TimeType

"""
Adjusts dt to the first day of its quarter.
"""
firstdayofquarter(dt::TimeType)::TimeType

"""
Adjusts dt to the last day of its quarter.
"""
lastdayofquarter(dt::TimeType)::TimeType

"""
Adjusts dt to the next day of week corresponding to dow with 1 = Monday, 2 = Tuesday, etc. Setting same=true allows the current dt to be considered as the next dow, allowing for no adjustment to occur.
"""
tonext(dt::TimeType, dow::Int; same::Bool=false)::TimeType

"""
Adjusts dt to the previous day of week corresponding to dow with 1 = Monday, 2 = Tuesday, etc. Setting same=true allows the current dt to be considered as the previous dow, allowing for no adjustment to occur.
"""
toprev(dt::TimeType, dow::Int; same::Bool=false)::TimeType

"""
Adjusts dt to the first dow of its month. Alternatively, of=Year will adjust to the first dow of the year.
"""
tofirst(dt::TimeType, dow::Int; of=Month)::TimeType

"""
Adjusts dt to the last dow of its month. Alternatively, of=Year will adjust to the last dow of the year.
"""
tolast(dt::TimeType, dow::Int; of=Month)::TimeType

"""
Adjusts dt by iterating at most limit iterations by step increments until func returns true. func must take a single TimeType argument and return a Bool. same allows dt to be considered in satisfying func.
"""
tonext(func::Function, dt::TimeType; step=Day(1), limit=10000, same=false)::TimeType

"""
Adjusts dt by iterating at most limit iterations by step increments until func returns true. func must take a single TimeType argument and return a Bool. same allows dt to be considered in satisfying func.
"""
toprev(func::Function, dt::TimeType; step=Day(-1), limit=10000, same=false)::TimeType

"""
Construct a CompoundPeriod from a Vector of Periods. All Periods of the same type will be added together.
"""
CompoundPeriod(periods)::Any

"""
Reduces the CompoundPeriod into its canonical form by applying the following rules:
"""
canonicalize(::CompoundPeriod)::CompoundPeriod

"""
For a given period, return the value associated with that period. For example, value(Millisecond(10)) returns 10 as an integer.
"""
value(x::Period)::Int64

"""
Return a sensible "default" value for the input Period by returning T(1) for Year, Month, and Day, and T(0) for Hour, Minute, Second, and Millisecond.
"""
default(p::Period)::Period

"""
Return the Vector of Periods that comprise the given CompoundPeriod.
"""
periods(::CompoundPeriod)::Vector{Period}

"""
Simultaneously return the floor and ceil of a Date or DateTime at resolution p. More efficient than calling both floor and ceil individually.
"""
floorceil(dt::TimeType, p::Period)::(TimeType, TimeType)

"""
Take the number of days since the rounding epoch (0000-01-01T00:00:00) and return the corresponding Date.
"""
epochdays2date(days)::Date

"""
Take the number of milliseconds since the rounding epoch (0000-01-01T00:00:00) and return the corresponding DateTime.
"""
epochms2datetime(milliseconds)::DateTime

"""
Take the given Date and return the number of days since the rounding epoch (0000-01-01T00:00:00) as an Int64.
"""
date2epochdays(dt::Date)::Int64

"""
Take the given DateTime and return the number of milliseconds since the rounding epoch (0000-01-01T00:00:00) as an Int64.
"""
datetime2epochms(dt::DateTime)::Int64

"""
Return the date portion of now().
"""
today()::Date

"""
Take the number of seconds since unix epoch 1970-01-01T00:00:00 and convert to the corresponding DateTime.
"""
unix2datetime(x)::DateTime

"""
Take the given DateTime and return the number of seconds since the unix epoch 1970-01-01T00:00:00 as a Float64.
"""
datetime2unix(dt::DateTime)::Float64

"""
Take the number of Julian calendar days since epoch -4713-11-24T12:00:00 and return the corresponding DateTime.
"""
julian2datetime(julian_days)::DateTime

"""
Take the given DateTime and return the number of Julian calendar days since the julian epoch -4713-11-24T12:00:00 as a Float64.
"""
datetime2julian(dt::DateTime)::Float64

"""
Take the number of Rata Die days since epoch 0000-12-31T00:00:00 and return the corresponding DateTime.
"""
rata2datetime(days)::DateTime

"""
Return the number of Rata Die days since epoch from the given Date or DateTime.
"""
datetime2rata(dt::TimeType)::Int64
