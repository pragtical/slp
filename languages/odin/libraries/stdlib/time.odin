import "core:time"

// Use `import "core:time"` for time support. The module provides `SCOPED_TICK_DURATION`, `accurate_sleep`, `benchmark` and `clock_from_duration`.
package time

  // Capture the duration the code in the current scope takes to execute.
  SCOPED_TICK_DURATION :: proc(d: ^Duration) -> Tick

  // Accurate sleep
  accurate_sleep :: proc(d: Duration)

  // Benchmark a procedure.
  benchmark :: proc(options: ^Benchmark_Options, allocator := context.allocator) -> (err: Benchmark_Error)

  // Obtain the time components from a duration.
  clock_from_duration :: proc(d: Duration) -> (hour, min, sec: int)

  // Obtain the time components from the number of seconds.
  clock_from_seconds :: proc(in_sec: u64) -> (hour, min, sec: int)

  // Obtain the time components from a stopwatch's total.
  clock_from_stopwatch :: proc(s: Stopwatch) -> (hour, min, sec: int)

  // Obtain the time components from a time.
  clock_from_time :: proc(t: Time) -> (hour, min, sec: int)

  // Convert datetime components into time.
  components_to_time :: proc(#any_int year, #any_int month, #any_int day, #any_int hour, #any_int minute, #any_int second: i64, #any_int nsec := i64(0)) -> (t: Time, ok: bool)

  // Convert datetime into time.
  compound_to_time :: proc(datetime: dt.DateTime) -> (t: Time, ok: bool)

  // Parse time into date components.
  date :: proc(t: Time) -> (year: int, month: Month, day: int)

  // Obtain the day of the date specified by time.
  day :: proc(t: Time) -> (day: int)

  // Calculate the duration elapsed between two times.
  diff :: proc(start, end: Time) -> Duration

  // Obtain the number of hours in a duration.
  duration_hours :: proc(d: Duration) -> f64

  // Obtain the number of microseconds in a duration.
  duration_microseconds :: proc(d: Duration) -> f64

  // Obtain the number of milliseconds in a duration.
  duration_milliseconds :: proc(d: Duration) -> f64

  // Obtain the number of minutes in a duration.
  duration_minutes :: proc(d: Duration) -> f64

  // Obtain the number of nanoseconds in a duration.
  duration_nanoseconds :: proc(d: Duration) -> i64

  // Round a duration to a specific unit
  duration_round :: proc(d, m: Duration) -> Duration

  // Obtain the number of seconds in a duration.
  duration_seconds :: proc(d: Duration) -> f64

  // Formats a `Duration` as a 24-hour `hh:mm:ss` string.
  duration_to_string_hms :: proc(d: Duration, buf: []u8) -> (res: string)

  // Truncate the duration to the specified unit.
  duration_truncate :: proc(d, m: Duration) -> Duration

  // Check if the CPU has invariant TSC.
  has_invariant_tsc :: proc() -> bool

  // Check if a year is a leap year.
  is_leap_year :: proc(year: int) -> (leap: bool)

  // Parse an ISO 8601 string into a datetime and a UTC offset in minutes.
  iso8601_to_components :: proc(iso_datetime: string) -> (res: dt.DateTime, utc_offset: int, is_leap: bool, consumed: int)

  // Parse an ISO 8601 string into a time and a UTC offset in minutes.
  iso8601_to_time_and_offset :: proc(iso_datetime: string, is_leap: ^bool = nil) -> (res: Time, utc_offset: int, consumed: int)

  // Parse an ISO 8601 string into a time with UTC offset applied to it.
  iso8601_to_time_utc :: proc(iso_datetime: string, is_leap: ^bool = nil) -> (res: Time, consumed: int)

  // Obtain the month of the date specified by time.
  month :: proc(t: Time) -> (month: Month)

  // Obtain the current time.
  now :: proc() -> Time

  // Obtain the time components from a duration, including nanoseconds.
  precise_clock_from_duration :: proc(d: Duration) -> (hour, min, sec, nanos: int)

  // Obtain the time components from a stopwatch's total, including nanoseconds
  precise_clock_from_stopwatch :: proc(s: Stopwatch) -> (hour, min, sec, nanos: int)

  // Obtain the time components from a time, including nanoseconds.
  precise_clock_from_time :: proc(t: Time) -> (hour, min, sec, nanos: int)

  // Read the timestamp counter of the CPU.
  read_cycle_counter :: proc() -> u64

  // Parse an RFC 3339 string into a datetime and a UTC offset in minutes.
  rfc3339_to_components :: proc(rfc_datetime: string) -> (res: dt.DateTime, utc_offset: int, is_leap: bool, consumed: int)

  // Parse an RFC 3339 string into a time and a UTC offset in minutes.
  rfc3339_to_time_and_offset :: proc(rfc_datetime: string, is_leap: ^bool = nil) -> (res: Time, utc_offset: int, consumed: int)

  // Parse an RFC 3339 string into time with a UTC offset applied to it.
  rfc3339_to_time_utc :: proc(rfc_datetime: string, is_leap: ^bool = nil) -> (res: Time, consumed: int)

  // Calculate the duration elapsed since a specific time.
  since :: proc(start: Time) -> Duration

  // Sleep for the specified duration.
  sleep :: proc(d: Duration)

  // Obtain the total time, counted by the stopwatch.
  stopwatch_duration :: proc(stopwatch: Stopwatch) -> Duration

  // Reset the stopwatch.
  stopwatch_reset :: proc(stopwatch: ^Stopwatch)

  // Start the stopwatch.
  stopwatch_start :: proc(stopwatch: ^Stopwatch)

  // Stop the stopwatch.
  stopwatch_stop :: proc(stopwatch: ^Stopwatch)

  // Add duration to a tick.
  tick_add :: proc(t: Tick, d: Duration) -> Tick

  // Obtain the difference between ticks.
  tick_diff :: proc(start, end: Tick) -> Duration

  // Incrementally obtain durations since last tick.
  tick_lap_time :: proc(prev: ^Tick) -> Duration

  // Obtain the current tick.
  tick_now :: proc() -> Tick

  // Obtain the duration since last tick.
  tick_since :: proc(start: Tick) -> Duration

  // Add duration to a time.
  time_add :: proc(t: Time, d: Duration) -> Time

  // Convert time into datetime.
  time_to_datetime :: proc(t: Time) -> (dt.DateTime, bool)

  // Serialize the timestamp as a RFC 3339 string.
  time_to_rfc3339 :: proc(time: Time, utc_offset : int = 0, include_nanos := true, allocator := context.allocator) -> (res: string, ok: bool)

  // Formats a `Time` as a 24-hour `hh:mm:ss` string.
  time_to_string_hms :: proc(t: Time, buf: []u8) -> (res: string)

  // Obtain the Unix timestamp in seconds from a Time.
  time_to_unix :: proc(t: Time) -> i64

  // Obtain the Unix timestamp in nanoseconds from a Time.
  time_to_unix_nano :: proc(t: Time) -> i64

  // Formats a Time as a dd-mm-yy date string.
  to_string_dd_mm_yy :: proc(t: Time, buf: []u8) -> (res: string)

  // Formats a Time as a dd-mm-yyyy date string.
  to_string_dd_mm_yyyy :: proc(t: Time, buf: []u8) -> (res: string)

  // Formats a `Time` as a 12-hour `hh:mm:ss pm` string
  to_string_hms_12 :: proc(t: Time, buf: []u8, ampm: [2]string = {" am", " pm"}) -> (res: string)

  // Formats a Time as a mm-dd-yy date string.
  to_string_mm_dd_yy :: proc(t: Time, buf: []u8) -> (res: string)

  // Formats a Time as a mm-dd-yyyy date string.
  to_string_mm_dd_yyyy :: proc(t: Time, buf: []u8) -> (res: string)

  // Formats a Time as a yy-mm-dd date string.
  to_string_yy_mm_dd :: proc(t: Time, buf: []u8) -> (res: string)

  // Formats a Time as a yyyy-mm-dd date string.
  to_string_yyyy_mm_dd :: proc(t: Time, buf: []u8) -> (res: string)

  // Obtain the CPU's TSC frequency, in hertz.
  tsc_frequency :: proc(fallback_sleep := 2 * Second) -> (u64, bool)

  // Obtain time from unix seconds and unix nanoseconds.
  unix :: proc(sec: i64, nsec: i64) -> Time

  // Obtain the week day of the date specified by time.
  weekday :: proc(t: Time) -> (weekday: Weekday)

  // Obtain the year of the date specified by time.
  year :: proc(t: Time) -> (year: int)
