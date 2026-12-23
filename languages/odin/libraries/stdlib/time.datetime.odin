import "core:time/datetime"

// Use `import "core:time/datetime"` for datetime support. The module provides `add_days_to_date`, `add_delta_to_date`, `add_delta_to_datetime` and `adjusted_remainder`.
package datetime

  // Add certain amount of days to a date.
  add_days_to_date :: proc(a: Date, days: i64) -> (date: Date, err: Error)

  // Add delta to a date.
  add_delta_to_date :: proc(a: Date, delta: Delta) -> (date: Date, err: Error)

  // Add delta to datetime.
  add_delta_to_datetime :: proc(a: DateTime, delta: Delta) -> (datetime: DateTime, err: Error)

  // x mod [1..b]
  adjusted_remainder :: proc(x, b: i64) -> (res: i64)
  // Biggest for `time.datetime`. Usage: `datetime.biggest(k, cond)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/time/datetime/internal.odin#L90)
  biggest :: proc(k: i64, cond: proc "contextless" (n: i64) -> bool) -> (d: i64)

  // Obtain a date from date components.
  components_to_date :: proc(#any_int year, #any_int month, #any_int day: i64) -> (date: Date, err: Error)

  // Obtain datetime from components.
  components_to_datetime :: proc(#any_int year, #any_int month, #any_int day, #any_int hour, #any_int minute, #any_int second: i64, #any_int nanos := i64(0)) -> (datetime: DateTime, err: Error)

  // Obtain an ordinal from date components.
  components_to_ordinal :: proc(#any_int year, #any_int month, #any_int day: i64) -> (ordinal: Ordinal, err: Error)

  // Obtain time from time components.
  components_to_time :: proc(#any_int hour, #any_int minute, #any_int second: i64, #any_int nanos := i64(0)) -> (time: Time, err: Error)

  // Obtain an ordinal from a date.
  date_to_ordinal :: proc(date: Date) -> (ordinal: Ordinal, err: Error)

  // Obtain the day number in a year
  day_number :: proc(date: Date) -> (day_number: i64, err: Error)

  // Calculate the weekday from an ordinal.
  day_of_week :: proc(ordinal: Ordinal) -> (day: Weekday)

  // Obtain the remaining number of days in a year.
  days_remaining :: proc(date: Date) -> (days_remaining: i64, err: Error)

  // Caller has to ensure y != 0
  divmod :: proc(x, y: $T, loc := #caller_location) -> (a: T, r: T)

  // Divides and floors
  floor_div :: proc(x, y: $T) -> (res: T)
  // Gcd for `time.datetime`. When `y == 0`, returns `x`. [Source](https://github.com/odin-lang/Odin/blob/master/core/time/datetime/internal.odin#L54)
  gcd :: proc(x, y: i64) -> (res: i64)

  // Half open: x mod [1..b]
  interval_mod :: proc(x, a, b: i64) -> (res: i64)

  // Check if a year is a leap year.
  is_leap_year :: proc(#any_int year: i64) -> (leap: bool)

  // Obtain the last day of a given month on a given year.
  last_day_of_month :: proc(#any_int year: i64, #any_int month: i8) -> (day: i8, err: Error)
  // Returns `x * y / gcd(x, y)`.
  lcm :: proc(x, y: i64) -> (res: i64)

  // Obtain the new year date of a given year.
  new_year :: proc(#any_int year: i64) -> (new_year: Date, err: Error)

  // Normalize the delta.
  normalize_delta :: proc(delta: Delta) -> (normalized: Delta, err: Error)

  // Obtain date using an Ordinal.
  ordinal_to_date :: proc(ordinal: Ordinal) -> (date: Date, err: Error)

  // Obtain an datetime from an ordinal.
  ordinal_to_datetime :: proc(ordinal: Ordinal) -> (datetime: DateTime, err: Error)
  // Product for `time.datetime`. Usage: `datetime.product(i, f, cond)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/time/datetime/internal.odin#L74)
  product :: proc(i: i64, f: proc "contextless" (n: i64) -> i64, cond: proc "contextless" (n: i64) -> bool) -> (res: i64)
  // Sign for `time.datetime`. When `v == 0`, returns `0`. [Source](https://github.com/odin-lang/Odin/blob/master/core/time/datetime/internal.odin#L8)
  sign :: proc(v: i64) -> (res: i64)
  // Smallest for `time.datetime`. Usage: `datetime.smallest(k, cond)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/time/datetime/internal.odin#L82)
  smallest :: proc(k: i64, cond: proc "contextless" (n: i64) -> bool) -> (d: i64)

  // Calculate the difference between two dates.
  subtract_dates :: proc(a, b: Date) -> (delta: Delta, err: Error)

  // Calculate the difference between two datetimes.
  subtract_datetimes :: proc(a, b: DateTime) -> (delta: Delta, err: Error)

  // Calculate a difference between two deltas.
  subtract_deltas :: proc(a, b: Delta) -> (delta: Delta, err: Error)
  // Add the elements of the input and return the accumulated total.
  sum :: proc(i: i64, f: proc "contextless" (n: i64) -> i64, cond: proc "contextless" (n: i64) -> bool) -> (res: i64)

  // Obtain an ordinal from a date.
  unsafe_date_to_ordinal :: proc(date: Date) -> (ordinal: Ordinal)

  // Obtain a date from an ordinal.
  unsafe_ordinal_to_date :: proc(ordinal: Ordinal) -> (date: Date)

  // Obtain a year and a day of the year from an ordinal.
  unsafe_ordinal_to_year :: proc(ordinal: Ordinal) -> (year: i64, day_ordinal: i64)

  // Check for errors in date formation.
  validate_date :: proc(date: Date) -> (err: Error)

  // Check for errors in datetime formation.
  validate_datetime :: proc(datetime: DateTime) -> (err: Error)

  // Check for errors in time formed by its components.
  validate_hour_minute_second :: proc(#any_int hour, #any_int minute, #any_int second, #any_int nano: i64) -> (err: Error)

  // Check for errors in Ordinal
  validate_ordinal :: proc(ordinal: Ordinal) -> (err: Error)

  // Check for errors in time formation
  validate_time :: proc(time: Time) -> (err: Error)

  // Check for errors in date formation given date components.
  validate_year_month_day :: proc(#any_int year, #any_int month, #any_int day: i64) -> (err: Error)

  // Obtain the end year of a given date.
  year_end :: proc(#any_int year: i64) -> (year_end: Date, err: Error)

  // Obtain the range of dates for a given year.
  year_range :: proc(#any_int year: i64, allocator := context.allocator) -> (range: []Date)
