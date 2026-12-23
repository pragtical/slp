defmodule Time do
  @moduledoc """
  A Time struct and functions.
  """

  @doc """
  Adds the `amount_to_add` of `unit`s to the given `time`. Available since Elixir 1.6.0.
  """
  @spec add(Calendar.time(), integer, :hour | :minute | System.time_unit()) :: t

  @doc """
  Returns `true` if the first time is strictly later than the second. Available since Elixir 1.15.0.
  """
  @spec after?(Calendar.time(), Calendar.time()) :: boolean()

  @doc """
  Returns `true` if the first time is strictly earlier than the second. Available since Elixir 1.15.0.
  """
  @spec before?(Calendar.time(), Calendar.time()) :: boolean()

  @doc """
  Compares two time structs. Available since Elixir 1.4.0.
  """
  @spec compare(Calendar.time(), Calendar.time()) :: :lt | :eq | :gt

  @doc """
  Similar to `Time.convert/2`, but raises an `ArgumentError` if the conversion between the two calendars is not possible. Available since Elixir 1.5.0.
  """
  @spec convert!(Calendar.time(), Calendar.calendar()) :: t

  @doc """
  Converts given `time` to a different calendar. Available since Elixir 1.5.0.
  """
  @spec convert(Calendar.time(), Calendar.calendar()) :: {:ok, t} | {:error, atom}

  @doc """
  Returns the difference between two times, considering only the hour, minute, second and microsecond. Available since Elixir 1.5.0.
  """
  @spec diff(Calendar.time(), Calendar.time(), :hour | :minute | System.time_unit()) :: integer

  @doc """
  Converts an Erlang time tuple to a `Time` struct.
  """
  @spec from_erl!(:calendar.time(), Calendar.microsecond(), Calendar.calendar()) :: t

  @doc """
  Parses the extended "Local time" format described by [ISO 8601:2019](https://en.wikipedia.org/wiki/ISO_8601).
  """
  @spec from_iso8601!(String.t(), Calendar.calendar()) :: t

  @doc """
  Parses the extended "Local time" format described by [ISO 8601:2019](https://en.wikipedia.org/wiki/ISO_8601).
  """
  @spec from_iso8601(String.t(), Calendar.calendar()) :: {:ok, t} | {:error, atom}

  @doc """
  Shifts given `time` by `duration` according to its calendar. Available since Elixir 1.17.0.
  """
  @spec shift(Calendar.time(), Duration.t() | [unit_pair]) :: t

  @doc """
  Converts given `time` to an Erlang time tuple.
  """
  @spec to_erl(Calendar.time()) :: :calendar.time()

  @doc """
  Converts the given time to [ISO 8601:2019](https://en.wikipedia.org/wiki/ISO_8601).
  """
  @spec to_iso8601(Calendar.time(), :extended | :basic) :: String.t()

  @doc """
  Converts a `Time` struct to a number of seconds after midnight. Available since Elixir 1.11.0.
  """
  @spec to_seconds_after_midnight(Calendar.time()) :: {non_neg_integer(), non_neg_integer()}

  @doc """
  Converts the given `time` to a string.
  """
  @spec to_string(Calendar.time()) :: String.t()

  @doc """
  Returns the given time with the microsecond field truncated to the given precision (`:microsecond`, `millisecond` or `:second`). Available since Elixir 1.6.0.
  """
  @spec truncate(t(), :microsecond | :millisecond | :second) :: t()

  @doc """
  Returns the current time in UTC, supporting a precision and a specific calendar. Available since Elixir 1.19.0.
  """
  @spec utc_now(:native | :microsecond | :millisecond | :second, Calendar.calendar()) :: t

  @doc """
  Returns the current time in UTC. Available since Elixir 1.4.0.
  """
  @spec utc_now(Calendar.calendar() | :native | :microsecond | :millisecond | :second) :: t
end
