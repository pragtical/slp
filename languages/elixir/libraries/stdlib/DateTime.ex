defmodule DateTime do
  @moduledoc """
  A datetime implementation with a time zone.
  """

  @doc """
  Returns `true` if the first datetime is strictly later than the second. Available since Elixir 1.15.0.
  """
  @spec after?(Calendar.datetime(), Calendar.datetime()) :: boolean()

  @doc """
  Returns `true` if the first datetime is strictly earlier than the second. Available since Elixir 1.15.0.
  """
  @spec before?(Calendar.datetime(), Calendar.datetime()) :: boolean()

  @doc """
  Compares two datetime structs. Available since Elixir 1.4.0.
  """
  @spec compare(Calendar.datetime(), Calendar.datetime()) :: :lt | :eq | :gt

  @doc """
  Converts a given `datetime` from one calendar to another. Available since Elixir 1.5.0.
  """
  @spec convert!(Calendar.datetime(), Calendar.calendar()) :: t

  @doc """
  Converts a number of Gregorian seconds to a `DateTime` struct. Available since Elixir 1.11.0.
  """
  @spec from_gregorian_seconds(integer(), Calendar.microsecond(), Calendar.calendar()) :: t

  @doc """
  Converts the given Unix time to `DateTime`.
  """
  @spec from_unix!(integer, :native | System.time_unit(), Calendar.calendar()) :: t

  @doc """
  Builds a datetime from date and time structs, raising on errors. Available since Elixir 1.11.0.
  """
  @spec new!(Date.t(), Time.t(), Calendar.time_zone(), Calendar.time_zone_database()) :: t

  @doc """
  Returns the current datetime in the provided time zone or raises on errors Available since Elixir 1.10.0.
  """
  @spec now!(Calendar.time_zone(), Calendar.time_zone_database()) :: t

  @doc """
  Shifts given `datetime` by `duration` according to its calendar. Available since Elixir 1.17.0.
  """
  @spec shift(Calendar.datetime(), Duration.duration(), Calendar.time_zone_database()) :: t

  @doc """
  Changes the time zone of a `DateTime` or raises on errors. Available since Elixir 1.10.0.
  """
  @spec shift_zone!(t, Calendar.time_zone(), Calendar.time_zone_database()) :: t

  @doc """
  Converts a `DateTime` into a `Date`.
  """
  @spec to_date(Calendar.datetime()) :: Date.t()

  @doc """
  Converts a `DateTime` struct to a number of Gregorian seconds and microseconds. Available since Elixir 1.11.0.
  """
  @spec to_gregorian_seconds(Calendar.datetime()) :: {integer(), non_neg_integer()}

  @doc """
  Converts the given datetime to [ISO 8601:2019](https://en.wikipedia.org/wiki/ISO_8601) format.
  """
  @spec to_iso8601(Calendar.datetime(), :basic | :extended, nil | integer()) :: String.t()

  @doc """
  Converts the given `datetime` into a `NaiveDateTime`.
  """
  @spec to_naive(Calendar.datetime()) :: NaiveDateTime.t()

  @doc """
  Converts the given `datetime` to a string according to its calendar.
  """
  @spec to_string(Calendar.datetime()) :: String.t()

  @doc """
  Converts a `DateTime` into `Time`.
  """
  @spec to_time(Calendar.datetime()) :: Time.t()

  @doc """
  Converts the given `datetime` to Unix time.
  """
  @spec to_unix(Calendar.datetime(), :native | System.time_unit()) :: integer

  @doc """
  Returns the given datetime with the microsecond field truncated to the given precision (`:microsecond`, `:millisecond` or `:second`). Available since Elixir 1.6.0.
  """
  @spec truncate(Calendar.datetime(), :microsecond | :millisecond | :second) :: t()

  @doc """
  Returns the current datetime in UTC, supporting a specific calendar and precision. Available since Elixir 1.15.0.
  """
  @spec utc_now(:native | :microsecond | :millisecond | :second, Calendar.calendar()) :: t

  @doc """
  Returns the current datetime in UTC.
  """
  @spec utc_now(Calendar.calendar() | :native | :microsecond | :millisecond | :second) :: t
end
