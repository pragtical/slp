## A singleton for working with time data.
class Time extends Object:

  ## Returns the current date as a dictionary of keys: `year`, `month`, `day`, and `weekday`.
  func get_date_dict_from_system(utc: bool = false) -> Dictionary: pass

  ## Converts the given Unix timestamp to a dictionary of keys: `year`, `month`, `day`, and `weekday`.
  func get_date_dict_from_unix_time(unix_time_val: int) -> Dictionary: pass

  ## Returns the current date as an ISO 8601 date string (YYYY-MM-DD).
  func get_date_string_from_system(utc: bool = false) -> String: pass

  ## Converts the given Unix timestamp to an ISO 8601 date string (YYYY-MM-DD).
  func get_date_string_from_unix_time(unix_time_val: int) -> String: pass

  ## Converts the given ISO 8601 date and time string (YYYY-MM-DDTHH:MM:SS) to a dictionary of keys: `year`, `month`, `day`, [code skip-lint]weekday[/code], `hour`, `minute`, and `second`.
  func get_datetime_dict_from_datetime_string(datetime: String, weekday: bool) -> Dictionary: pass

  ## Returns the current date as a dictionary of keys: `year`, `month`, `day`, `weekday`, `hour`, `minute`, `second`, and `dst` (Daylight Savings Time).
  func get_datetime_dict_from_system(utc: bool = false) -> Dictionary: pass

  ## Converts the given Unix timestamp to a dictionary of keys: `year`, `month`, `day`, `weekday`, `hour`, `minute`, and `second`.
  func get_datetime_dict_from_unix_time(unix_time_val: int) -> Dictionary: pass

  ## Converts the given dictionary of keys to an ISO 8601 date and time string (YYYY-MM-DDTHH:MM:SS).
  func get_datetime_string_from_datetime_dict(datetime: Dictionary, use_space: bool) -> String: pass

  ## Returns the current date and time as an ISO 8601 date and time string (YYYY-MM-DDTHH:MM:SS).
  func get_datetime_string_from_system(utc: bool = false, use_space: bool = false) -> String: pass

  ## Converts the given Unix timestamp to an ISO 8601 date and time string (YYYY-MM-DDTHH:MM:SS).
  func get_datetime_string_from_unix_time(unix_time_val: int, use_space: bool = false) -> String: pass

  ## Converts the given timezone offset in minutes to a timezone offset string. For example, -480 returns "-08:00", 345 returns "+05:45", and 0 returns "+00:00".
  func get_offset_string_from_offset_minutes(offset_minutes: int) -> String: pass

  ## Returns the amount of time passed in milliseconds since the engine started.
  func get_ticks_msec() -> int: pass

  ## Returns the amount of time passed in microseconds since the engine started.
  func get_ticks_usec() -> int: pass

  ## Returns the current time as a dictionary of keys: `hour`, `minute`, and `second`.
  func get_time_dict_from_system(utc: bool = false) -> Dictionary: pass

  ## Converts the given time to a dictionary of keys: `hour`, `minute`, and `second`.
  func get_time_dict_from_unix_time(unix_time_val: int) -> Dictionary: pass

  ## Returns the current time as an ISO 8601 time string (HH:MM:SS).
  func get_time_string_from_system(utc: bool = false) -> String: pass

  ## Converts the given Unix timestamp to an ISO 8601 time string (HH:MM:SS).
  func get_time_string_from_unix_time(unix_time_val: int) -> String: pass

  ## Returns the current time zone as a dictionary of keys: `bias` and `name`.
  func get_time_zone_from_system() -> Dictionary: pass

  ## Converts a dictionary of time values to a Unix timestamp.
  func get_unix_time_from_datetime_dict(datetime: Dictionary) -> int: pass

  ## Converts the given ISO 8601 date and/or time string to a Unix timestamp. The string can contain a date only, a time only, or both.
  func get_unix_time_from_datetime_string(datetime: String) -> int: pass

  ## Returns the current Unix timestamp in seconds based on the system time in UTC. This method is implemented by the operating system and always returns the time in UTC. The Unix timestamp is the number of seconds passed since 1970-01-01 at 00:00:00, the [url=https://en.wikipedia.org/wiki/Unix_time]Unix epoch[/url].
  func get_unix_time_from_system() -> float: pass

  ## The month of January, represented numerically as `01`.
  const MONTH_JANUARY = 1

  ## The month of February, represented numerically as `02`.
  const MONTH_FEBRUARY = 2

  ## The month of March, represented numerically as `03`.
  const MONTH_MARCH = 3

  ## The month of April, represented numerically as `04`.
  const MONTH_APRIL = 4

  ## The month of May, represented numerically as `05`.
  const MONTH_MAY = 5

  ## The month of June, represented numerically as `06`.
  const MONTH_JUNE = 6

  ## The month of July, represented numerically as `07`.
  const MONTH_JULY = 7

  ## The month of August, represented numerically as `08`.
  const MONTH_AUGUST = 8

  ## The month of September, represented numerically as `09`.
  const MONTH_SEPTEMBER = 9

  ## The month of October, represented numerically as `10`.
  const MONTH_OCTOBER = 10

  ## The month of November, represented numerically as `11`.
  const MONTH_NOVEMBER = 11

  ## The month of December, represented numerically as `12`.
  const MONTH_DECEMBER = 12

  ## The day of the week Sunday, represented numerically as `0`.
  const WEEKDAY_SUNDAY = 0

  ## The day of the week Monday, represented numerically as `1`.
  const WEEKDAY_MONDAY = 1

  ## The day of the week Tuesday, represented numerically as `2`.
  const WEEKDAY_TUESDAY = 2

  ## The day of the week Wednesday, represented numerically as `3`.
  const WEEKDAY_WEDNESDAY = 3

  ## The day of the week Thursday, represented numerically as `4`.
  const WEEKDAY_THURSDAY = 4

  ## The day of the week Friday, represented numerically as `5`.
  const WEEKDAY_FRIDAY = 5

  ## The day of the week Saturday, represented numerically as `6`.
  const WEEKDAY_SATURDAY = 6
