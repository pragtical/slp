-doc """
Erlang/OTP stdlib module. Call its exports as `calendar:Function(Args)`.
""".
-module(calendar).

  -doc """
  Computes the number of gregorian days starting with year 0 and ending at the specified date.
  Types: `Date :: date(), Days :: integer()`.
  """.
  -spec date_to_gregorian_days(Date) -> Days.

  -doc """
  Equivalent to date_to_gregorian_days({Year, Month, Day}).
  Types: `Year :: year(), Month :: month(), Day :: day(), Days :: integer()`.
  """.
  -spec date_to_gregorian_days(Year, Month, Day) -> Days.

  -doc """
  Computes the number of gregorian seconds starting with year 0 and ending at the specified date and time.
  Types: `DateTime :: datetime(), Seconds :: integer()`.
  """.
  -spec datetime_to_gregorian_seconds(DateTime) -> Seconds.

  -doc """
  Computes the day of the week from the specified Year, Month, and Day. Returns the day of the week as 1: Monday, 2: Tuesday, and so on.
  Types: `Date :: date()`.
  """.
  -spec day_of_the_week(Date) -> daynum().

  -doc """
  Equivalent to day_of_the_week({Year, Month, Day}).
  Types: `Year :: year(), Month :: month(), Day :: day()`.
  """.
  -spec day_of_the_week(Year, Month, Day) -> daynum().

  -doc """
  Computes the date from the specified number of gregorian days.
  Types: `Days :: integer()`.
  """.
  -spec gregorian_days_to_date(Days) -> date().

  -doc """
  Computes the date and time from the specified number of gregorian seconds.
  Types: `Seconds :: integer()`.
  """.
  -spec gregorian_seconds_to_datetime(Seconds) -> datetime().

  -doc """
  Checks if the specified year is a leap year.
  Types: `Year :: year()`.
  """.
  -spec is_leap_year(Year) -> boolean().

  -doc """
  Returns tuple {Year, WeekNum} representing the ISO week number for the actual date. To determine the actual date, use function local_time/0.
  """.
  -spec iso_week_number() -> yearweeknum().

  -doc """
  Returns tuple {Year, WeekNum} representing the ISO week number for the specified date.
  Types: `Date :: date()`.
  """.
  -spec iso_week_number(Date) -> yearweeknum().

  -doc """
  Computes the number of days in a month.
  Types: `Year :: year(), Month :: month(), LastDay :: ldom()`.
  """.
  -spec last_day_of_the_month(Year, Month) -> LastDay.

  -doc """
  Returns the local time reported by the underlying operating system.
  """.
  -spec local_time() -> datetime().

  -doc """
  Equivalent to local_time_to_system_time(LocalTime, []).
  """.
  -spec local_time_to_system_time(datetime1970()) -> pos_integer().

  -doc """
  Converts local time into system time. Error will occur if the local time is non existing or ambiguous due to DST, see calendar:local_time_to_universal_time_dst/1.
  Types: `Options :: [Option], Option :: {unit, erlang:time_unit()}`.
  """.
  -spec local_time_to_system_time(datetime1970(), Options) -> pos_integer().

  -doc """
  Converts from local time to Universal Coordinated Time (UTC). DateTime1 must refer to a local date after Jan 1, 1970.
  Types: `DateTime1 :: datetime1970(), DateTime2 :: datetime1970()`.
  """.
  -spec local_time_to_universal_time(DateTime1) -> DateTime2.

  -doc """
  Converts from local time to Universal Coordinated Time (UTC). DateTime1 must refer to a local date after Jan 1, 1970.
  Types: `DateTime1 :: datetime1970(), DateTime :: datetime1970()`.
  """.
  -spec local_time_to_universal_time_dst(DateTime1) -> [DateTime].

  -doc """
  Returns Universal Coordinated Time (UTC) converted from the return value from erlang:timestamp/0.
  Types: `Now :: erlang:timestamp()`.
  """.
  -spec now_to_datetime(Now) -> datetime1970().

  -doc """
  Returns local date and time converted from the return value from erlang:timestamp/0.
  Types: `Now :: erlang:timestamp()`.
  """.
  -spec now_to_local_time(Now) -> datetime1970().

  -doc """
  Returns Universal Coordinated Time (UTC) converted from the return value from erlang:timestamp/0.
  Types: `Now :: erlang:timestamp()`.
  """.
  -spec now_to_universal_time(Now) -> datetime1970().

  -doc """
  Equivalent to rfc3339_to_system_time(DateTimeString, []).
  Types: `DateTimeString :: rfc3339_string()`.
  """.
  -spec rfc3339_to_system_time(DateTimeString) -> integer().

  -doc """
  Converts an RFC 3339 timestamp into system time. The data format of RFC 3339 timestamps is described by RFC 3339. Starting from OTP 25.1, the minutes part of the time zone is optional.
  Types: `DateTimeString :: rfc3339_string(), Options :: [Option], Option :: {unit, rfc3339_time_unit()}`.
  """.
  -spec rfc3339_to_system_time(DateTimeString, Options) -> integer().

  -doc """
  Converts a specified number of seconds into days, hours, minutes, and seconds. Time is always non-negative, but Days is negative if argument Seconds is.
  Types: `Seconds :: integer(), Days :: integer(), Time :: time()`.
  """.
  -spec seconds_to_daystime(Seconds) -> {Days, Time}.

  -doc """
  Computes the time from the specified number of seconds. Seconds must be less than the number of seconds per day (86400).
  Types: `Seconds :: secs_per_day()`.
  """.
  -spec seconds_to_time(Seconds) -> time().

  -doc """
  Converts a specified system time into local date and time.
  Types: `Time :: integer(), TimeUnit :: erlang:time_unit()`.
  """.
  -spec system_time_to_local_time(Time, TimeUnit) -> datetime().

  -doc """
  Equivalent to system_time_to_rfc3339(Time, []).
  Types: `Time :: integer(), DateTimeString :: rfc3339_string()`.
  """.
  -spec system_time_to_rfc3339(Time) -> DateTimeString.

  -doc """
  Converts a system time into an RFC 3339 timestamp.
  Types: `Time :: integer(), Options :: [Option], Option :: {offset, offset()} | {time_designator, byte()} | {unit, rfc3339_time_unit()} | {return, string | binary}, DateTimeString :: rfc3339_string()`.
  """.
  -spec system_time_to_rfc3339(Time, Options) -> DateTimeString.

  -doc """
  Converts a specified system time into universal date and time.
  Types: `Time :: integer(), TimeUnit :: erlang:time_unit()`.
  """.
  -spec system_time_to_universal_time(Time, TimeUnit) -> datetime().

  -doc """
  Returns the difference between two {Date, Time} tuples. T2 is to refer to an epoch later than T1.
  Types: `T1 :: datetime(), T2 :: datetime(), Days :: integer(), Time :: time()`.
  """.
  -spec time_difference(T1, T2) -> {Days, Time}.

  -doc """
  Returns the number of seconds since midnight up to the specified time.
  Types: `Time :: time()`.
  """.
  -spec time_to_seconds(Time) -> secs_per_day().

  -doc """
  Returns the Universal Coordinated Time (UTC) reported by the underlying operating system. Returns local time if universal time is unavailable.
  """.
  -spec universal_time() -> datetime().

  -doc """
  Converts from Universal Coordinated Time (UTC) to local time. DateTime must refer to a date after Jan 1, 1970.
  Types: `DateTime :: datetime1970()`.
  """.
  -spec universal_time_to_local_time(DateTime) -> datetime().

  -doc """
  Equivalent to universal_time_to_system_time(LocalTime, []).
  """.
  -spec universal_time_to_system_time(datetime()) -> integer().

  -doc """
  Converts universal time into system time.
  Types: `Options :: [Option], Option :: {unit, erlang:time_unit()}`.
  """.
  -spec universal_time_to_system_time(datetime(), Options) -> integer().

  -doc """
  This function checks if a date is a valid.
  Types: `Date :: date()`.
  """.
  -spec valid_date(Date) -> boolean().

  -doc """
  Equivalent to valid_date({Year, Month, Day}).
  Types: `Year :: integer(), Month :: integer(), Day :: integer()`.
  """.
  -spec valid_date(Year, Month, Day) -> boolean().
