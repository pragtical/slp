// Use `import time` for time support. The module provides `FormatDate`, `FormatDelimiter`, `FormatTime` and `Weekday`.
module time

  // The unsigned zero year for internal calculations.
  // Must be 1 mod 400, and times before it will not compute correctly,
  // but otherwise can be changed at will.
  pub const absolute_zero_year
  // Days before constant used by `time`. Refer to the named constant so the value follows the selected target.
  pub const days_before

  // Use `time.days_in_year` for the declared value `365`.
  pub const days_in_year
  // Days per 100 years in `time`, defined as `days_in_year * 100 + 24`.
  pub const days_per_100_years
  // Days per 400 years in `time`, defined as `days_in_year * 400 + 97`.
  pub const days_per_400_years
  // Days per 4 years in `time`, defined as `days_in_year * 4 + 1`.
  pub const days_per_4_years
  // Days string in `time`, defined as `'MonTueWedThuFriSatSun'`.
  pub const days_string
  // Hour in `time`, defined as `Duration(60 * minute)`.
  pub const hour

  // http_date_len is the byte length of an HTTP-date value (RFC 9110 IMF-fixdate),
  // e.g. "Sun, 06 Nov 1994 08:49:37 GMT".
  pub const http_date_len

  // 	day         = Duration(24 * hour)
  // infinite is the maximum i64 duration, used by APIs that support waiting forever.
  pub const infinite
  // Long days constant used by `time`. Refer to the named constant so the value follows the selected target.
  pub const long_days
  // Long months constant used by `time`. Refer to the named constant so the value follows the selected target.
  pub const long_months
  // Microsecond in `time`, defined as `Duration(1000 * nanosecond)`.
  pub const microsecond
  // Millisecond in `time`, defined as `Duration(1000 * microsecond)`.
  pub const millisecond
  // Minute in `time`, defined as `Duration(60 * second)`.
  pub const minute
  // Month days constant used by `time`. Refer to the named constant so the value follows the selected target.
  pub const month_days
  // Months string in `time`, defined as `'JanFebMarAprMayJunJulAugSepOctNovDec'`.
  pub const months_string
  // Nanosecond in `time`, defined as `Duration(1)`.
  pub const nanosecond
  // Second in `time`, defined as `Duration(1000 * millisecond)`.
  pub const second
  // Seconds per day in `time`, defined as `24 * seconds_per_hour`.
  pub const seconds_per_day
  // Seconds per hour in `time`, defined as `60 * seconds_per_minute`.
  pub const seconds_per_hour

  // Use `time.seconds_per_minute` for the declared value `60`.
  pub const seconds_per_minute
  // Seconds per week in `time`, defined as `7 * seconds_per_day`.
  pub const seconds_per_week

  // FormatDelimiter contains different date formats.
  pub enum FormatDate

  // FormatDelimiter contains different time/date delimiters.
  pub enum FormatDelimiter

  // FormatDelimiter contains different time formats.
  pub enum FormatTime

  // Weekday is the day of the week in ISO 8601 numbering (Monday = 1 …
  // Sunday = 7), matching the builtin `day_of_week` and `Time.day_of_week`.
  pub enum Weekday

  // days returns the duration as a floating point number of days.
  pub fn (s Duration) days() f64

  // debug returns a detailed breakdown of the Duration, as: 'Duration: - 50days, 4h, 3m, 7s, 541ms, 78us, 9ns'.
  pub fn (s Duration) debug() string

  // hours returns the duration as a floating point number of hours.
  pub fn (s Duration) hours() f64

  // microseconds returns the duration as an integer number of microseconds.
  pub fn (s Duration) microseconds() i64

  // milliseconds returns the duration as an integer number of milliseconds.
  pub fn (s Duration) milliseconds() i64

  // minutes returns the duration as a floating point number of minutes.
  pub fn (s Duration) minutes() f64

  // nanoseconds returns the duration as an integer number of nanoseconds.
  pub fn (s Duration) nanoseconds() i64

  // The following functions return floating point numbers because it's common to
  // consider all of them in sub-one intervals
  // seconds returns the duration as a floating point number of seconds.
  pub fn (s Duration) seconds() f64

  // str pretty prints the duration over the full i64 range, including infinite.
  //
  // ```
  // h:m:s      // 5:02:33
  // m:s.mi<s>  // 2:33.015
  // s.mi<s>    // 33.015s
  // mi.mc<ms>  // 15.007ms
  // mc.ns<ns>  // 7.234us
  // ns<ns>     // 234ns
  // ```
  pub fn (s Duration) str() string

  // some *nix system functions (e.g. `C.poll()`, C.epoll_wait()) accept an `int`
  // value as *timeout in milliseconds* with the special value `-1` meaning "infinite"
  pub fn (s Duration) sys_milliseconds() int

  // times allows you to return fractional unit durations, based on an existing duration.
  // For example, you can: `half_an_hour := time.hour.times(0.5)` .
  pub fn (s Duration) times(x f64) Duration

  // return absolute timespec for now()+d
  pub fn (s Duration) timespec() C.timespec

  // offset_at returns the UTC offset in seconds for `unix_time` in the location.
  pub fn (s Location) offset_at(unix_time i64) !int

  // unix_nanosecond_to_local resolves a Unix timestamp and nanosecond to a Time
  // in the location.
  // The returned `Time` keeps `unix` as the absolute UTC epoch instant; the
  // calendar fields are the wall time in `loc`. `is_local` stays false.
  // A `nanosecond` outside `0 .. 999_999_999` is carried into `unix_time`, as in `unix_nanosecond`.
  pub fn (s Location) unix_nanosecond_to_local(unix_time i64, nanosecond int) !Time

  // unix_to_local resolves a Unix timestamp to a Time in the location.
  pub fn (s Location) unix_to_local(unix_time i64) !Time

  // zone_at returns the active zone rule for `unix_time`.
  pub fn (s Location) zone_at(unix_time i64) !Zone

  // elapsed returns the Duration since the last start call.
  pub fn (s StopWatch) elapsed() Duration

  // pause resets the `start` time and adds the current elapsed time to `elapsed`.
  pub fn (s StopWatch) pause()

  // restart restarts the stopwatch. If the timer was paused, it restarts counting.
  pub fn (s StopWatch) restart()

  // start starts the stopwatch. If the timer was paused, it continues counting.
  pub fn (s StopWatch) start()

  // stop stops the timer, by setting the end time to the current time.
  pub fn (s StopWatch) stop()

  // stop prevents further ticks, waits for the worker to finish, and removes any
  // buffered tick without closing c. Repeated and concurrent calls are safe.
  pub fn (s Ticker) stop()

  // add returns a new time with the given duration added.
  pub fn (s Time) add(duration_in_nanosecond Duration) Time

  // add_date returns t shifted by the given number of years, months and days,
  // normalizing months and clamping the day to the target month's last day.
  // The time of day, nanoseconds and location are preserved. Ambiguous wall
  // times prefer the input's UTC offset when valid; nonexistent wall times
  // use that offset, normalizing to a nearby valid time.
  pub fn (s Time) add_date(years int, months int, days int) Time

  // add_days returns a new time struct with an added number of days.
  pub fn (s Time) add_days(days int) Time

  // add_seconds returns a new time struct with an added number of seconds.
  pub fn (s Time) add_seconds(seconds int) Time

  // as_local returns the exact same time, as the receiver `t`, but with its .is_local field set to true.
  // See also #Time.utc_to_local .
  pub fn (s Time) as_local() Time

  // as_utc returns the exact same time, as the receiver `t`, but with its .is_local field set to false.
  // See also #Time.local_to_utc .
  pub fn (s Time) as_utc() Time

  // clean returns a date string in a clean form.
  // It has the following format:
  // - a date string in "HH:mm" format (24h) for current day
  // - a date string in "MMM D HH:mm" format (24h) for date of current year
  // - a date string formatted with format function for other dates
  pub fn (s Time) clean() string

  // clean12 returns a date string in a clean form.
  // It has the following format:
  // - a date string in "h:mm a.m./p.m." format (12h) for current day
  // - a date string in "MMM D h:mm a.m./p.m." format (12h) for date of current year
  // - a date string formatted with format function for other dates
  pub fn (s Time) clean12() string

  // custom_format returns a date with custom format.
  // YYYY pads nonnegative years to at least four digits; YY pads their final two digits.
  // Negative years retain their existing token formatting.
  //
  // | Category         | Token | Output                                 |
  // |:-----------------|:------|:---------------------------------------|
  // |          Era     | N     | BC AD                                  |
  // |                  | NN    | Before Christ, Anno Domini             |
  // |         Year     | YY    | 00 01 ... 98 99                        |
  // |                  | YYYY  | 0000 0001 ... 9999                    |
  // |      Quarter     | Q     | 1 2 3 4                                |
  // |                  | QQ    | 01 02 03 04                            |
  // |                  | Qo    | 1st 2nd 3rd 4th                        |
  // |        Month     | M     | 1 2 ... 11 12                          |
  // |                  | Mo    | 1st 2nd ... 11th 12th                  |
  // |                  | MM    | 01 02 ... 11 12                        |
  // |                  | MMM   | Jan Feb ... Nov Dec                    |
  // |                  | MMMM  | January February ... November December |
  // | Week of Year     | w     | 1 2 ... 52 53                          |
  // |                  | wo    | 1st 2nd ... 52nd 53rd                  |
  // |                  | ww    | 01 02 ... 52 53                        |
  // | Day of Month     | D     | 1 2 ... 30 31                          |
  // |                  | Do    | 1st 2nd ... 30th 31st                  |
  // |                  | DD    | 01 02 ... 30 31                        |
  // |  Day of Year     | DDD   | 1 2 ... 364 365                        |
  // |                  | DDDo  | 1st 2nd ... 364th 365th                |
  // |                  | DDDD  | 001 002 ... 364 365                    |
  // |  Day of Week     | d     | 0 1 ... 5 6 (Sun-Sat)                  |
  // |                  | c     | 1 2 ... 6 7 (Mon-Sun)                  |
  // |                  | dd    | Su Mo ... Fr Sa                        |
  // |                  | ddd   | Sun Mon ... Fri Sat                    |
  // |                  | dddd  | Sunday Monday ... Friday Saturday      |
  // |        AM/PM     | A     | AM PM                                  |
  // |                  | a     | am pm                                  |
  // |         Hour     | H     | 0 1 ... 22 23                          |
  // |                  | HH    | 00 01 ... 22 23                        |
  // |                  | h     | 1 2 ... 11 12                          |
  // |                  | hh    | 01 02 ... 11 12                        |
  // |                  | i     | 0 1 ... 11 12 1 ... 11                 |
  // |                  | ii    | 00 01 ... 11 12 01 ... 11              |
  // |                  | k     | 1 2 ... 23 24                          |
  // |                  | kk    | 01 02 ... 23 24                        |
  // |       Minute     | m     | 0 1 ... 58 59                          |
  // |                  | mm    | 00 01 ... 58 59                        |
  // |       Second     | s     | 0 1 ... 58 59                          |
  // |                  | ss    | 00 01 ... 58 59                        |
  // |       Offset     | Z     | -7 -6 ... +5 +6                        |
  // |                  | ZZ    | -0700 -0630 ... +0545 +0600            |
  // |                  | ZZZ   | -07:00 -06:30 ... +05:45 +06:00        |
  //
  // Usage:
  // ```v
  // println(time.now().custom_format('MMMM Mo YY N kk:mm:ss A')) // output like: January 1st 22 AD 13:45:33 PM
  // ```
  pub fn (s Time) custom_format(s string) string

  // day_of_week returns the current day as an integer.
  pub fn (s Time) day_of_week() int

  // days_from_unix_epoch - return the number of days since the Unix epoch 1970-01-01.
  // A detailed description of the algorithm here is in:
  // http://howardhinnant.github.io/date_algorithms.html
  // Note that method will return negative values for days before 1970-01-01.
  pub fn (s Time) days_from_unix_epoch() int

  // ddmmy returns a date string in "DD.MM.YYYY" format.
  pub fn (s Time) ddmmy() string

  // debug returns detailed breakdown of time (`Time{ year: YYYY month: MM day: dd hour: HH: minute: mm second: ss nanosecond: nanos unix: unix is_local: false }`).
  pub fn (s Time) debug() string

  // format returns a date string in "YYYY-MM-DD HH:mm" format (24h).
  pub fn (s Time) format() string

  // format_rfc3339 returns a date string in "YYYY-MM-DDTHH:mm:ss.123Z" format (24 hours, see https://www.rfc-editor.org/rfc/rfc3339.html)
  // RFC3339 is an Internet profile, based on the ISO 8601 standard for for representation of dates and times using the Gregorian calendar.
  // It is intended to improve consistency and interoperability, when representing and using date and time in Internet protocols.
  pub fn (s Time) format_rfc3339() string

  // format_rfc3339_micro returns a date string in "YYYY-MM-DDTHH:mm:ss.123456Z" format (24 hours, see https://www.rfc-editor.org/rfc/rfc3339.html)
  pub fn (s Time) format_rfc3339_micro() string

  // format_rfc3339_nano returns a date string in "YYYY-MM-DDTHH:mm:ss.123456789Z" format (24 hours, see https://www.rfc-editor.org/rfc/rfc3339.html)
  pub fn (s Time) format_rfc3339_nano() string

  // format_ss returns a date string in "YYYY-MM-DD HH:mm:ss" format (24h).
  pub fn (s Time) format_ss() string

  // format_ss_micro returns a date string in "YYYY-MM-DD HH:mm:ss.123456" format (24h).
  pub fn (s Time) format_ss_micro() string

  // format_ss_milli returns a date string in "YYYY-MM-DD HH:mm:ss.123" format (24h).
  pub fn (s Time) format_ss_milli() string

  // format_ss_nano returns a date string in "YYYY-MM-DD HH:mm:ss.123456789" format (24h).
  pub fn (s Time) format_ss_nano() string

  // from_json_string implements a custom decoder for json2 (unix)
  pub fn (s Time) from_json_number(raw_number string) !

  // from_json_string decodes iso8601/rfc3339/unix values, with or without JSON string quotes.
  pub fn (s Time) from_json_string(raw_string string) !

  // get_fmt_time_str returns a date string with specified
  // FormatDelimiter and FormatDate type.
  pub fn (s Time) get_fmt_date_str(fmt_dlmtr FormatDelimiter, fmt_date FormatDate) string

  // get_fmt_str returns a date string with specified FormatDelimiter, FormatTime type, and FormatDate type.
  pub fn (s Time) get_fmt_str(fmt_dlmtr FormatDelimiter, fmt_time FormatTime, fmt_date FormatDate) string

  // get_fmt_time_str returns a date string with specified FormatTime type.
  pub fn (s Time) get_fmt_time_str(fmt_time FormatTime) string

  // hhmm returns a date string in "HH:mm" format (24h).
  pub fn (s Time) hhmm() string

  // hhmm12 returns a date string in "hh:mm" format (12h).
  pub fn (s Time) hhmm12() string

  // hhmmss returns a date string in "HH:mm:ss" format (24h).
  pub fn (s Time) hhmmss() string

  // http_header_string returns a date string in the format used in HTTP headers, as defined in RFC 2616.
  // e.g. "Sun, 06 Nov 1994 08:49:37 GMT"
  pub fn (s Time) http_header_string() string

  // in resolves `t` as a Time in `loc`.
  pub fn (s Time) in(loc &Location) !Time

  // is_utc returns true, when the receiver `t` is a UTC time, and false otherwise.
  // See also #Time.utc_to_local .
  pub fn (s Time) is_utc() bool

  // is_zero returns true when `t` is the zero value of `time.Time`.
  pub fn (s Time) is_zero() bool

  // local - return the time `t`, converted to the currently active local timezone.
  pub fn (s Time) local() Time

  // local_to_utc converts the receiver `t` to the corresponding UTC time, if it contains local time.
  // If the receiver already does contain UTC time, it returns it unchanged.
  pub fn (s Time) local_to_utc() Time

  // local_unix returns the UNIX local time with second resolution.
  // For IANA locations this is the absolute unix instant plus the zone offset
  // active at that instant (wall-clock seconds since epoch in that location).
  pub fn (s Time) local_unix() i64

  // location returns the IANA location associated with `t`, if any.
  pub fn (s Time) location() ?&Location

  // long_weekday_str returns the current day as a string.
  pub fn (s Time) long_weekday_str() string

  // md returns a date string in "MMM D" format.
  pub fn (s Time) md() string

  // push_to_http_header appends the 29-byte HTTP-date to buffer, as defined in RFC 2616.
  // e.g. "Sun, 06 Nov 1994 08:49:37 GMT"
  pub fn (s Time) push_to_http_header(mut buffer []u8)

  // relative returns a string representation of the difference between t
  // and the current time.
  //
  // Sample outputs:
  // ```
  // // future
  // now
  // in 5 minutes
  // in 1 day
  // on Feb 17
  // // past
  // 2 hours ago
  // last Jan 15
  // 5 years ago
  // ```
  pub fn (s Time) relative() string

  // relative_short returns a string saying how long ago a time occurred as follows:
  // 0-30 seconds: `"now"`; 30-60 seconds: `"1m"`; anything else is rounded to the
  // nearest minute, hour, day, or year
  //
  // Sample outputs:
  // ```
  // // future
  // now
  // in 5m
  // in 1d
  // // past
  // 2h ago
  // 5y ago
  // ```
  pub fn (s Time) relative_short() string

  // smonth returns the month name abbreviation.
  pub fn (s Time) smonth() string

  // str returns the time in the same format as `parse` expects ("YYYY-MM-DD HH:mm:ss").
  pub fn (s Time) str() string

  // strftime returns the formatted time using `strftime(3)`.
  pub fn (s Time) strftime(fmt string) string

  // to_json implements a custom encoder for json2 (rfc3339).
  pub fn (s Time) to_json() string

  // unix returns the UNIX time with second resolution.
  pub fn (s Time) unix() i64

  // unix_micro returns the UNIX time with microsecond resolution.
  pub fn (s Time) unix_micro() i64

  // unix_milli returns the UNIX time with millisecond resolution.
  pub fn (s Time) unix_milli() i64

  // unix_nano returns the UNIX time with nanosecond resolution.
  pub fn (s Time) unix_nano() i64

  // utc_to_local converts the receiver `u` to the corresponding local time, if it contains UTC time.
  // If the receiver already does contain local time, it returns it unchanged.
  pub fn (s Time) utc_to_local() Time

  // week_of_year returns the current week of year as an integer.
  // follow ISO 8601 standard
  pub fn (s Time) week_of_year() int

  // weekday returns the day of the week of t.
  pub fn (s Time) weekday() Weekday

  // weekday_str returns the current day as a string 3 letter abbreviation.
  pub fn (s Time) weekday_str() string

  // write_http_header writes the 29-byte HTTP-date ("Sun, 06 Nov 1994 08:49:37 GMT",
  // RFC 9110 IMF-fixdate) at dst, which may point into a fixed array or a dynamic
  // array's data, at any offset. dst_len is the number of writable bytes at dst;
  // an error is returned when it is less than http_date_len, so a caller cannot
  // silently overrun its buffer. No allocation on the success path.
  pub fn (s Time) write_http_header(dst &u8, dst_len int) !

  // year_day returns the current day of the year as an integer.
  // See also #Time.custom_format .
  pub fn (s Time) year_day() int

  // ymmdd returns a date string in "YYYY-MM-DD" format.
  pub fn (s Time) ymmdd() string

  // zone returns the active zone rule for `t`, if it has an IANA location.
  pub fn (s Time) zone() !Zone

  // msg implements the `IError.msg()` method for `TimeParseError`.
  pub fn (s TimeParseError) msg() string

  // reset cancels the old expiration and starts a new one after d. It discards any
  // buffered time value, so receives after reset returns use the new expiration.
  // It returns true if the old timer was active, or false if it had already sent
  // its value or been stopped. Concurrent stop and reset calls are serialized.
  pub fn (s Timer) reset(d Duration) bool

  // stop prevents further sends and discards any buffered time value without
  // closing c. It returns true if it stopped an active timer, or false if the timer
  // had already sent its value or been stopped. Concurrent calls are safe.
  pub fn (s Timer) stop() bool

  // Time.new returns a time struct with the calculated Unix time.
  pub fn Time.new(t Time) Time

  // clock returns a monotonic clock reading in milliseconds.
  // Its origin is platform-dependent; subtract readings to measure elapsed time.
  pub fn clock() i64

  // date_from_days_after_unix_epoch - convert number of `days` after the unix epoch 1970-01-01, to a Time.
  // Only the year, month and day of the returned Time will be set, everything else will be 0.
  pub fn date_from_days_after_unix_epoch(days int) Time

  // day_of_week returns the current day of a given year, month, and day, as an integer.
  // The result is from 1 (Monday) to 7 (Sunday), also for the years before 1 of the
  // proleptic Gregorian calendar, where the year 0 is 1 BC.
  pub fn day_of_week(y int, m int, d int) int

  // days_from_unix_epoch - return the number of days since the Unix epoch 1970-01-01.
  // A detailed description of the algorithm here is in:
  // http://howardhinnant.github.io/date_algorithms.html
  // Note that function will return negative values for days before 1970-01-01.
  pub fn days_from_unix_epoch(year int, month int, day int) int

  // days_in_month returns a number of days in a given month.
  pub fn days_in_month(month int, year int) !int

  // is_leap_year checks if a given a year is a leap year.
  pub fn is_leap_year(year int) bool

  // load_location loads an IANA time zone location from ZONEINFO, system zoneinfo
  // paths, V's installed zoneinfo.zip, or registered fallback loaders.
  pub fn load_location(name string) !&Location

  // new returns a time struct with the calculated Unix time.
  pub fn new(t Time) Time

  // new_stopwatch initializes a new StopWatch with the current time as start.
  pub fn new_stopwatch(opts StopWatchOptions) StopWatch

  // new_ticker returns a Ticker that ticks every d, which must be positive.
  // The channel holds at most one tick. Call stop when finished with the ticker.
  pub fn new_ticker(d Duration) &Ticker

  // new_timer creates a Timer that sends the current time after at least d.
  // Nonpositive durations expire immediately. Its channel holds at most one value.
  pub fn new_timer(d Duration) &Timer

  // now returns the current local time.
  pub fn now() Time

  // offset returns time zone UTC offset in seconds.
  pub fn offset() int

  // parse returns the time from a date string in "YYYY-MM-DD HH:mm:ss" format.
  pub fn parse(s string) !Time

  // parse_duration parses a duration string, such as `'300ms'`, `'-1.5h'` or `'2h45m30.5s'`.
  // A duration string is an optional sign followed by one or more decimal numbers,
  // each with an optional fraction and a mandatory unit suffix.
  // The valid units are `ns`, `us` (or `µs`), `ms`, `s`, `m` and `h`.
  // A zero duration can also be written without a unit, as `0`, `+0` or `-0`.
  // It returns an error when `s` is not a valid duration string, or when the duration
  // does not fit in the `i64` range of nanoseconds that a `Duration` can hold.
  // Example: assert time.parse_duration('1h30m')! == 90 * time.minute
  // Example: assert time.parse_duration('-1.5s')! == -1500 * time.millisecond
  // Example: assert time.parse_duration('1.000000001s')!.nanoseconds() == 1_000_000_001
  pub fn parse_duration(s string) !Duration

  // parse_format parses the string `s`, as a custom `format`, containing the following specifiers:
  // The format must cover the entire input; trailing text, including whitespace, is rejected.
  //
  // |Category| Format | Description |
  // |:-----  | :----- | :---------- |
  // |Year    | YYYY   | 4 digit year, 0000..9999 |
  // |        | YY     | 2 digit year, 00..99 |
  // |Month   | M      | month, 1..12 |
  // |        | MM     | month, 2 digits, 01..12 |
  // |        | MMM    | month, three letters, Jan..Dec |
  // |        | MMMM   | name of month |
  // |Day     | D      | day of the month, 1..31 |
  // |        | DD     | day of the month, 01..31 |
  // |        | d      | day of week, 0..6 |
  // |        | c      | day of week, 1..7 |
  // |        | dd     | day of week, Su..Sa |
  // |        | ddd    | day of week, Sun..Sat |
  // |        | dddd   | day of week, Sunday..Saturday |
  // |Hour    | H      | hour, 0..23 |
  // |        | HH     | hour, 00..23 |
  // |        | h      | hour, 0..23 |
  // |        | hh     | hour, 0..23 |
  // |        | k      | hour, 0..23 |
  // |        | kk     | hour, 0..23 |
  // |Minute  | m      | minute, 0..59 |
  // |        | mm     | minute, 0..59 |
  // |Second  | s      | second, 0..59 |
  // |        | ss     | second, 0..59 |
  // |AM/PM   | A      | AM or PM; hour must be 1..12 |
  // |        | a      | am or pm; hour must be 1..12 |
  // Unpadded clock tokens H, h, k, m and s accept one or two digits; their doubled forms
  // require exactly two digits. Leading zeros are accepted for clock tokens.
  pub fn parse_format(s string, format string) !Time

  // Convert header string formatted as RFC 2616 to Time.
  pub fn parse_http_header_string(s string) !Time

  // parse_iso8601 parses the ISO 8601 time format yyyy-MM-ddTHH:mm:ss.dddddd+dd:dd as local time.
  // The fraction part is difference in milli seconds, and the last part is offset from UTC time.
  // Both can be +/- HH:mm .
  // A `Z`, `+00:00` or `-00:00` suffix returns a UTC time. Any other offset is kept, as in
  // `parse_rfc3339`: the calendar fields stay as written, `zone()` reports the offset,
  // and `unix()` is the absolute instant.
  // See https://en.wikipedia.org/wiki/ISO_8601 .
  // Remarks: not all of ISO 8601 is supported; checks and support for leapseconds should be added.
  pub fn parse_iso8601(s string) !Time

  // parse_rfc2616 returns the time from a date string in RFC 3339 datetime format.
  // Wed, 06 Nov 2024 08:49:37 GMT  ; RFC 822, updated by RFC 1123
  // Wednesday, 06-Nov-24 08:49:37 GMT ; RFC 850, obsoleted by RFC 1036
  // Wed Nov 6 08:49:37 2024       ; ANSI C's asctime() format
  pub fn parse_rfc2616(s string) !Time

  // parse_rfc2822 returns the time from a date string in RFC 2822 datetime format.
  pub fn parse_rfc2822(s string) !Time

  // parse_rfc3339 returns the time from a date string in RFC 3339 datetime format.
  // A `Z`, `+00:00` or `-00:00` suffix returns a UTC time. Any other numeric offset
  // is kept: the result has the calendar fields as written, in a fixed-offset
  // location whose `zone()` reports that offset, while `unix()` and the
  // `format_rfc3339*()` methods give the same absolute (UTC) instant.
  // For example, `2024-07-15T18:30:45-05:00` gives hour 18, `zone()!.offset == -18000`,
  // and `format_rfc3339()` returns `2024-07-15T23:30:45.000Z`.
  // See also https://ijmacd.github.io/rfc3339-iso8601/ for a visual reference of
  // the differences between ISO-8601 and RFC 3339.
  pub fn parse_rfc3339(s string) !Time

  // portable_timegm does the same as C._mkgmtime, but unlike it, can work with dates before the Unix epoch of 1970-01-01 .
  pub fn portable_timegm(t &C.tm) i64

  // register_zoneinfo_loader registers a fallback loader for IANA time zone data.
  // Registered loaders are used after ZONEINFO, system zoneinfo paths, and V's
  // installed zoneinfo.zip have been tried.
  pub fn register_zoneinfo_loader(loader ZoneinfoLoaderFn)

  // since returns the time duration elapsed since a given time.
  pub fn since(t Time) Duration

  // sleep suspends the execution of the calling thread for a given duration (in nanoseconds).
  pub fn sleep(duration Duration)

  // sys_mono_now returns a *monotonically increasing time*, NOT a time adjusted for daylight savings, location etc.
  pub fn sys_mono_now() u64

  // ticks returns the number of milliseconds since the UNIX epoch.
  // On Windows ticks returns the number of milliseconds elapsed since system start.
  // Its 64-bit uptime counter does not wrap after 49.7 days.
  pub fn ticks() i64

  // unix returns a Time calculated from the given Unix timestamp in seconds since 1970-01-01 .
  pub fn unix(epoch i64) Time

  // unix_micro returns a Time calculated from the given Unix timestamp in microseconds since 1970-01-01 .
  pub fn unix_micro(us i64) Time

  // unix_microsecond returns a Time struct, given an Unix timestamp in seconds, and a microsecond value.
  // A `microsecond` outside `0 .. 999_999` is carried into the seconds, as in `unix_nanosecond`.
  pub fn unix_microsecond(epoch i64, microsecond int) Time

  // unix_milli returns a Time calculated from the given Unix timestamp in milliseconds since 1970-01-01 .
  pub fn unix_milli(ms i64) Time

  // unix_nano returns a Time calculated from the given Unix timestamp in nanoseconds since 1970-01-01 .
  pub fn unix_nano(ns i64) Time

  // unix_nanosecond returns a Time struct given a Unix timestamp in seconds and a nanosecond value.
  // A `nanosecond` outside `0 .. 999_999_999` is carried into the seconds, so the result is the
  // same instant with its `nanosecond` field in that range: `unix_nanosecond(0, -1)` is
  // 1969-12-31 23:59:59.999999999 .
  pub fn unix_nanosecond(abs_unix_timestamp i64, nanosecond int) Time

  // unix_now returns the current UNIX time in seconds (UTC), i.e. the value
  // that `utc().unix()` would produce, without constructing a `Time` (no
  // calendar conversion, no allocation). It is the cheapest wall-clock read
  // available — a plain `time()` call, served from the vDSO on Linux — and is
  // the natural choice for second-resolution caches, timeouts and TTL checks.
  pub fn unix_now() i64

  // until returns the duration until t.
  // It is shorthand for t - now(), using the wall clock.
  // As with Time subtraction, the interval must fit in Duration.
  pub fn until(t Time) Duration

  // update_http_header refreshes an HTTP-date previously written at dst (by
  // write_http_header) from last_unix to now_unix, rewriting ONLY the digits
  // whose value changed: within the same minute that is the 2 seconds digits;
  // minute and hour rollovers add 2 digits each; a day rollover (or
  // last_unix <= 0 / now_unix <= 0) falls back to a full write_http_header,
  // which is the only path that pays calendar math — at a 1 Hz refresh cadence,
  // once per day. The caller passes the same UTC unix seconds it will keep for
  // the next call. No allocation on the success path.
  pub fn update_http_header(dst &u8, dst_len int, last_unix i64, now_unix i64) !

  // utc returns the current UTC time.
  pub fn utc() Time

  // in most systems, these are __quad_t, which is an i64
  pub struct C {
  pub:
    // Dw high date time of `C`. in most systems, these are __quad_t, which is an i64
    dwHighDateTime u32
    // Dw low date time of `C`. in most systems, these are __quad_t, which is an i64
    dwLowDateTime u32
    // It interval associated with `C`.
    it_interval C.timespec
    // It value associated with `C`.
    it_value C.timespec

    // C `long tm_gmtoff`: pointer-width, which V's `int` already matches (i64 on
    // 64-bit, i32 on 32-bit), unlike the 32-bit C `int` fields above.
    tm_gmtoff int
    // Tm hour of `C`. in most systems, these are __quad_t, which is an i64
    tm_hour i32
    // Tm isdst of `C`. in most systems, these are __quad_t, which is an i64
    tm_isdst i32
    // Tm mday of `C`. in most systems, these are __quad_t, which is an i64
    tm_mday i32
    // Tm minimum of `C`. in most systems, these are __quad_t, which is an i64
    tm_min i32
    // Tm mon of `C`. in most systems, these are __quad_t, which is an i64
    tm_mon i32
    // Tm sec of `C`. in most systems, these are __quad_t, which is an i64
    tm_sec i32
    // Tm wday of `C`. in most systems, these are __quad_t, which is an i64
    tm_wday i32
    // Tm yday of `C`. in most systems, these are __quad_t, which is an i64
    tm_yday i32
    // Tm year of `C`. in most systems, these are __quad_t, which is an i64
    tm_year i32
    // Tv nsec of `C`. in most systems, these are __quad_t, which is an i64
    tv_nsec i64
    // Tv sec of `C`. in most systems, these are __quad_t, which is an i64
    tv_sec i64
    // Tv sec of `C`. in most systems, these are __quad_t, which is an i64
    tv_sec u64
    // Tv usec of `C`. in most systems, these are __quad_t, which is an i64
    tv_usec u64
  }

  // Location contains parsed IANA time zone data.
  pub struct Location {
  pub:
    // Name identifying the `Location` entry in `time`. Used by `zone_at()`.
    name string
  }

  // StopWatch is used to measure elapsed time.
  pub struct StopWatch {
  pub:
    // Ending position of the span described by `StopWatch`. Example initializer: `end: 7`. Used by `start()` and `restart()`.
    end u64
    // Starting position of the span described by `StopWatch`. Example initializer: `start: 0`. Used by `restart()` and `pause()`.
    start u64
  }
  // Options for stop watch in `time`. Pass to `time.new_stopwatch()`.
  pub struct StopWatchOptions {
  pub:

    // Defaults to `true` when omitted from the `StopWatchOptions` initializer.
    auto_start bool
  }

  // Ticker delivers periodic time values on a buffered channel, dropping ticks
  // when the receiver falls behind. Create tickers with new_ticker and call stop
  // when finished to release the worker. The channel stays open after stop.
  pub struct Ticker {
  pub:
    // C of `Ticker`. Used by `stop()`.
    c chan Time
  }

  // Time contains various time units for a point in time.
  pub struct Time {
  pub:
    // Day of `Time`. Example initializer: `day: 1`. Used by `days_from_unix_epoch()` and `weekday()`.
    day int
    // Hour of `Time`. Example initializer: `hour: 0`. Used by `add_date()` and `format()`.
    hour int

    // used to make time.now().local().local() == time.now().local()
    is_local bool
    // Minute of `Time`. Example initializer: `minute: 0`. Used by `add_date()` and `format()`.
    minute int
    // Month of `Time`. Example initializer: `month: 12`. Used by `days_from_unix_epoch()` and `weekday()`.
    month int
    // Nanosecond of `Time`. Example initializer: `nanosecond: 123456789`. Used by `add_date()` and `format_ss_milli()`.
    nanosecond int
    // Second of `Time`. Example initializer: `second: 0`. Used by `add_date()` and `format_ss()`.
    second int
    // Year of `Time`. Example initializer: `year: 1980`. Used by `days_from_unix_epoch()` and `weekday()`.
    year int
  }

  // TimeParseError represents a time parsing error.
  pub struct TimeParseError {
  }

  // Timer sends one time value on its buffered channel after a duration elapses.
  // Create timers with new_timer. Call stop when abandoning an active timer to
  // release its worker. The channel stays open after firing, stop, and reset.
  pub struct Timer {
  pub:
    // C of `Timer`. Used by `reset()`.
    c chan Time
  }

  // Zone describes one time zone rule in an IANA location.
  pub struct Zone {
  pub:
    // Whether `Zone` is destination. Example initializer: `is_dst: true`.
    is_dst bool
    // Name identifying the `Zone` entry in `time`. Example initializer: `name: 'Current'`.
    name string
    // Starting offset within the data described by `Zone`. Example initializer: `offset: 3600`.
    offset int
  }

  // A lot of these are taken from the Go library.
  pub type Duration
  // Represents zoneinfo loader function in `time`. Pass to `time.register_zoneinfo_loader()`.
  pub type ZoneinfoLoaderFn
