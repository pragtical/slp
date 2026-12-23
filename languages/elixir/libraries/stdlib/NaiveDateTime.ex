defmodule NaiveDateTime do
  @moduledoc """
  A NaiveDateTime struct (without a time zone) and functions.
  """

  @doc """
  Adds a specified amount of time to a `NaiveDateTime`. Available since Elixir 1.4.0.
  """
  @spec add(Calendar.naive_datetime(), integer, :day | :hour | :minute | System.time_unit()) :: t

  @doc """
  Returns `true` if the first `NaiveDateTime` is strictly later than the second. Available since Elixir 1.15.0.
  """
  @spec after?(Calendar.naive_datetime(), Calendar.naive_datetime()) :: boolean()

  @doc """
  Returns `true` if the first `NaiveDateTime` is strictly earlier than the second. Available since Elixir 1.15.0.
  """
  @spec before?(Calendar.naive_datetime(), Calendar.naive_datetime()) :: boolean()

  @doc """
  Calculates a `NaiveDateTime` that is the first moment for the given `NaiveDateTime`. Available since Elixir 1.15.0.
  """
  @spec beginning_of_day(Calendar.naive_datetime()) :: t

  @doc """
  Compares two `NaiveDateTime` structs. Available since Elixir 1.4.0.
  """
  @spec compare(Calendar.naive_datetime(), Calendar.naive_datetime()) :: :lt | :eq | :gt

  @doc """
  Converts the given `naive_datetime` from one calendar to another. Available since Elixir 1.5.0.
  """
  @spec convert!(Calendar.naive_datetime(), Calendar.calendar()) :: t

  @doc """
  Calculates a `NaiveDateTime` that is the last moment for the given `NaiveDateTime`. Available since Elixir 1.15.0.
  """
  @spec end_of_day(Calendar.naive_datetime()) :: t

  @doc """
  Converts a number of gregorian seconds to a `NaiveDateTime` struct. Available since Elixir 1.11.0.
  """
  @spec from_gregorian_seconds(integer(), Calendar.microsecond(), Calendar.calendar()) :: t

  @doc """
  Parses the extended "Date and time of day" format described by [ISO 8601:2019](https://en.wikipedia.org/wiki/ISO_8601).
  """
  @spec from_iso8601!(String.t(), Calendar.calendar()) :: t

  @doc """
  Parses the extended "Date and time of day" format described by [ISO 8601:2019](https://en.wikipedia.org/wiki/ISO_8601).
  """
  @spec from_iso8601(String.t(), Calendar.calendar()) :: {:ok, t} | {:error, atom}

  @doc """
  Returns the "local time" for the machine the Elixir program is running on. Available since Elixir 1.10.0.
  """
  @spec local_now(Calendar.calendar()) :: t

  @doc """
  Builds a naive datetime from date and time structs. Available since Elixir 1.11.0.
  """
  @spec new!(Date.t(), Time.t()) :: t

  @doc """
  Builds a naive datetime from date and time structs.
  """
  @spec new(Date.t(), Time.t()) :: {:ok, t}

  @doc """
  Shifts given `naive_datetime` by `duration` according to its calendar. Available since Elixir 1.17.0.
  """
  @spec shift(Calendar.naive_datetime(), Duration.duration()) :: t

  @doc """
  Converts a `NaiveDateTime` into a `Date`.
  """
  @spec to_date(Calendar.naive_datetime()) :: Date.t()

  @doc """
  Converts a `NaiveDateTime` struct to an Erlang datetime tuple.
  """
  @spec to_erl(Calendar.naive_datetime()) :: :calendar.datetime()

  @doc """
  Converts a `NaiveDateTime` struct to a number of gregorian seconds and microseconds. Available since Elixir 1.11.0.
  """
  @spec to_gregorian_seconds(Calendar.naive_datetime()) :: {integer(), non_neg_integer()}

  @doc """
  Converts the given naive datetime to [ISO 8601:2019](https://en.wikipedia.org/wiki/ISO_8601).
  """
  @spec to_iso8601(Calendar.naive_datetime(), :basic | :extended) :: String.t()

  @doc """
  Converts the given naive datetime to a string according to its calendar.
  """
  @spec to_string(Calendar.naive_datetime()) :: String.t()

  @doc """
  Converts a `NaiveDateTime` into `Time`.
  """
  @spec to_time(Calendar.naive_datetime()) :: Time.t()

  @doc """
  Returns the given naive datetime with the microsecond field truncated to the given precision (`:microsecond`, `:millisecond` or `:second`). Available since Elixir 1.6.0.
  """
  @spec truncate(Calendar.naive_datetime(), :microsecond | :millisecond | :second) :: t()

  @doc """
  Returns the current naive datetime in UTC, supporting a specific calendar and precision. Available since Elixir 1.15.0.
  """
  @spec utc_now(:native | :microsecond | :millisecond | :second, Calendar.calendar()) :: t

  @doc """
  Returns the current naive datetime in UTC. Available since Elixir 1.4.0.
  """
  @spec utc_now(Calendar.calendar() | :native | :microsecond | :millisecond | :second) :: t
end
