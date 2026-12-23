import std/times

## The `times` module contains routines and types for dealing with time using the `proleptic Gregorian calendar<https://en.wikipedia.org/wiki/Proleptic_Gregorian_calendar>`_. It's also available for the `JavaScript target <backends.html#backends-the-javascript-target>`_.
module times
  ## Convert a quantity of some duration unit to another duration unit. This proc only deals with integers, so the result might be truncated. `convert(Days, Hours, 2) == 48`.
  proc convert*(unitFrom, unitTo: FixedTimeUnit, quantity: T): T

  ## Returns true if `year` is a leap year.
  proc isLeapYear*(year: int): bool

  ## Get the number of days in `month` of `year`.
  proc getDaysInMonth*(month: Month, year: int): int
  ## Returns the day of the year. Equivalent with `dateTime(year, month, monthday, 0, 0, 0, 0).yearday`. `getDayOfYear(1, mJan, 2000) == 0`.
  proc getDayOfYear*(monthday: MonthdayRange, month: Month, year: int)
  ## Returns the day of the week enum from day, month and year. Equivalent with `dateTime(year, month, monthday, 0, 0, 0, 0).weekday`. `getDayOfWeek(13, mJun, 1990) == dWed`.
  proc getDayOfWeek*(monthday: MonthdayRange, month: Month, year: int): WeekDay

  ## Get the number of days in a `year`
  proc getDaysInYear*(year: int): int

  ## Returns the number of weeks in the specified ISO 8601 week-based year, which can be either 53 or 52.
  proc getWeeksInIsoYear*(y: IsoYear): IsoWeekRange
  ## Returns the ISO 8601 week and year.
  proc getIsoWeekAndYear*(dt: DateTime)

  ## Converts the duration to the number of whole weeks.
  proc inWeeks*(dur: Duration): int64

  ## Converts the duration to the number of whole days.
  proc inDays*(dur: Duration): int64

  ## Converts the duration to the number of whole hours.
  proc inHours*(dur: Duration): int64

  ## Converts the duration to the number of whole minutes.
  proc inMinutes*(dur: Duration): int64

  ## Converts the duration to the number of whole seconds.
  proc inSeconds*(dur: Duration): int64

  ## Converts the duration to the number of whole milliseconds.
  proc inMilliseconds*(dur: Duration): int64

  ## Converts the duration to the number of whole microseconds.
  proc inMicroseconds*(dur: Duration): int64

  ## Converts the duration to the number of whole nanoseconds.
  proc inNanoseconds*(dur: Duration): int64

  ## Converts a duration into an array consisting of fixed time units.
  proc toParts*(dur: Duration): DurationParts

  ## Get the longest representable duration.
  proc high*(typ: typedesc[Duration]): Duration

  ## Get the longest representable duration of negative direction.
  proc low*(typ: typedesc[Duration]): Duration
  ## Return the magnitude, removing the sign of a negative value.
  proc abs*(a: Duration): Duration

  ## Create a `Time <#Time>`_ from a unix timestamp and a nanosecond part.
  proc initTime*(unix: int64, nanosecond: NanosecondRange): Time

  ## Get the fractional part of a `Time` as the number of nanoseconds of the second.
  proc nanosecond*(time: Time): NanosecondRange
  ## Convert a unix timestamp (seconds since `1970-01-01T00:00:00Z`) to a `Time`. `$fromUnix(0).utc == "1970-01-01T00:00:00Z"`.
  proc fromUnix*(unix: int64): Time

  ## Convert `t` to a unix timestamp (seconds since `1970-01-01T00:00:00Z`). See also `toUnixFloat` for subsecond resolution.
  proc toUnix*(t: Time): int64

  ## Convert a Windows file time (100-nanosecond intervals since `1601-01-01T00:00:00Z`) to a `Time`.
  proc fromWinTime*(win: int64): Time

  ## Convert `t` to a Windows file time (100-nanosecond intervals since `1601-01-01T00:00:00Z`).
  proc toWinTime*(t: Time): int64

  ## Gets the current time as a `Time` with up to nanosecond resolution.
  proc getTime*(): Time
  ## Get the longest representable duration.
  proc high*(typ: typedesc[Time]): Time
  ## Get the longest representable duration of negative direction.
  proc low*(typ: typedesc[Time]): Time

  ## The number of nanoseconds after the second, in the range 0 to 999_999_999.
  proc nanosecond*(dt: DateTime): NanosecondRange

  ## The number of seconds after the minute, in the range 0 to 59.
  proc second*(dt: DateTime): SecondRange

  ## The number of minutes after the hour, in the range 0 to 59.
  proc minute*(dt: DateTime): MinuteRange

  ## The number of hours past midnight, in the range 0 to 23.
  proc hour*(dt: DateTime): HourRange

  ## The day of the month, in the range 1 to 31.
  proc monthday*(dt: DateTime): MonthdayRange

  ## The month as an enum, the ordinal value is in the range 1 to 12.
  proc month*(dt: DateTime): Month

  ## The year, using astronomical year numbering (meaning that before year 1 is year 0, then year -1 and so on).
  proc year*(dt: DateTime): int

  ## The day of the week as an enum, the ordinal value is in the range 0 (monday) to 6 (sunday).
  proc weekday*(dt: DateTime): WeekDay

  ## The number of days since January 1, in the range 0 to 365.
  proc yearday*(dt: DateTime): YeardayRange

  ## Determines whether DST is in effect. Always false for the JavaScript backend.
  proc isDst*(dt: DateTime): bool

  ## The timezone represented as an implementation of `Timezone`.
  proc timezone*(dt: DateTime): Timezone

  ## The offset in seconds west of UTC, including any offset due to DST. Note that the sign of this number is the opposite of the one in a formatted offset string like `+01:00` (which would be equivalent to the UTC offset `-3600`).
  proc utcOffset*(dt: DateTime): int

  ## Returns whether `t` is a leap day, i.e. Feb 29 in a leap year. This matters as it affects time offset calculations.
  proc isLeapDay*(dt: DateTime): bool

  ## Converts a `DateTime` to a `Time` representing the same point in time.
  proc toTime*(dt: DateTime): Time

  ## The name of the timezone.
  proc name*(zone: Timezone): string

  ## Returns the `ZonedTime` for some point in time.
  proc zonedTimeFromTime*(zone: Timezone, time: Time): ZonedTime

  ## Returns the `ZonedTime` for some local time.
  proc zonedTimeFromAdjTime*(zone: Timezone, adjTime: Time): ZonedTime
  ## Convert `time` into a `DateTime` using `zone` as the timezone.
  proc inZone*(time: Time, zone: Timezone): DateTime
  ## Convert `time` into a `DateTime` using `zone` as the timezone.
  proc inZone*(dt: DateTime, zone: Timezone): DateTime

  ## Get the `Timezone` implementation for the UTC timezone.
  proc utc*(): Timezone

  ## Get the `Timezone` implementation for the local timezone.
  proc local*(): Timezone

  ## Shorthand for `dt.inZone(utc())`.
  proc utc*(dt: DateTime): DateTime

  ## Shorthand for `dt.inZone(local())`.
  proc local*(dt: DateTime): DateTime

  ## Shorthand for `t.inZone(utc())`.
  proc utc*(t: Time): DateTime

  ## Shorthand for `t.inZone(local())`.
  proc local*(t: Time): DateTime

  ## Get the current time as a  `DateTime` in the local timezone. Shorthand for `getTime().local`.
  proc now*(): DateTime

  ## Gets the current local date as a string of the format `YYYY-MM-dd`.
  proc getDateStr*(dt = now()): string

  ## Gets the current local clock time as a string of the format `HH:mm:ss`.
  proc getClockStr*(dt = now()): string

  ## Construct a new time format for parsing & formatting time types.
  proc initTimeFormat*(format: string): TimeFormat
  ## Overload that validates `format` at compile time. `"2000-01-01" == "2000-01-01".parse(f).format(f)`.
  proc format*(dt: DateTime, f: string, loc: DateTimeLocale = DefaultLocale): string

  ## Overload that validates `format` at compile time.
  proc format*(dt: DateTime, f: static[string]): string

  ## adapter for strformat. Not intended to be called directly.
  proc formatValue*(result: var string; value: DateTime | Time, specifier: string)
  ## Overload that validates `format` at compile time. `"2000-01-01" == "2000-01-01".parse(f).format(f)`.
  proc format*(time: Time, f: string, zone: Timezone = local()): string
  ## Overload that validates `format` at compile time. `"2000-01-01" == "2000-01-01".parse(f).format(f)`.
  proc format*(time: Time, f: static[string], zone: Timezone = local()): string

  ## Shorthand for constructing a `TimeFormat` and using it to parse `input` as a `DateTime`, then converting it a `Time`.
  proc parseTime*(input, f: string, zone: Timezone): Time
  ## Shorthand for constructing a `TimeFormat` and using it to parse `input` as a `DateTime`, then converting it a `Time`. `parseTime(tStr, "yyyy-MM-dd'T'HH:mm:sszzz", utc()) == fromUnix(0)`.
  proc parseTime*(input: string, f: static[string], zone: Timezone): Time

  ## Gives the difference between `startDt` and `endDt` as a `TimeInterval`. The following guarantees about the result is given:
  proc between*(startDt, endDt: DateTime): TimeInterval

  ## Converts a `TimeInterval` into an array consisting of its time units, starting with nanoseconds and ending with years.
  proc toParts*(ti: TimeInterval): TimeIntervalParts

  ## TimeInterval of `nanos` nanoseconds.
  proc nanoseconds*(nanos: int): TimeInterval

  ## TimeInterval of `micros` microseconds.
  proc microseconds*(micros: int): TimeInterval

  ## TimeInterval of `ms` milliseconds.
  proc milliseconds*(ms: int): TimeInterval

  ## TimeInterval of `s` seconds.
  proc seconds*(s: int): TimeInterval

  ## TimeInterval of `m` minutes.
  proc minutes*(m: int): TimeInterval

  ## TimeInterval of `h` hours.
  proc hours*(h: int): TimeInterval

  ## TimeInterval of `d` days.
  proc days*(d: int): TimeInterval

  ## TimeInterval of `w` weeks.
  proc weeks*(w: int): TimeInterval

  ## TimeInterval of `m` months.
  proc months*(m: int): TimeInterval

  ## TimeInterval of `y` years.
  proc years*(y: int): TimeInterval

  ## Gets time after the UNIX epoch (1970) in seconds. It is a float because sub-second resolution is likely to be supported (depending on the hardware/OS).
  proc epochTime*(): float
