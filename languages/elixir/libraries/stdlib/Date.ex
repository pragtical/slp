defmodule Date do
  @moduledoc """
  A Date struct and functions.
  """

  @doc """
  Adds the number of days to the given `date`. Available since Elixir 1.5.0.
  """
  @spec add(Calendar.date(), integer()) :: t

  @doc """
  Returns `true` if the first date is strictly later than the second. Available since Elixir 1.15.0.
  """
  @spec after?(Calendar.date(), Calendar.date()) :: boolean()

  @doc """
  Returns `true` if the first date is strictly earlier than the second. Available since Elixir 1.15.0.
  """
  @spec before?(Calendar.date(), Calendar.date()) :: boolean()

  @doc """
  Calculates a date that is the first day of the month for the given `date`. Available since Elixir 1.11.0.
  """
  @spec beginning_of_month(Calendar.date()) :: t()

  @doc """
  Calculates a date that is the first day of the week for the given `date`. Available since Elixir 1.11.0.
  """
  @spec beginning_of_week(Calendar.date(), starting_on :: :default | atom) :: Date.t()

  @doc """
  Compares two date structs. Available since Elixir 1.4.0.
  """
  @spec compare(Calendar.date(), Calendar.date()) :: :lt | :eq | :gt

  @doc """
  Similar to `Date.convert/2`, but raises an `ArgumentError` if the conversion between the two calendars is not possible. Available since Elixir 1.5.0.
  """
  @spec convert!(Calendar.date(), Calendar.calendar()) :: t

  @doc """
  Calculates the day-of-era and era for a given calendar `date`. Available since Elixir 1.8.0.
  """
  @spec day_of_era(Calendar.date()) :: {Calendar.day(), non_neg_integer()}

  @doc """
  Calculates the ordinal day of the week of a given `date`. Available since Elixir 1.4.0.
  """
  @spec day_of_week(Calendar.date(), starting_on :: :default | atom) :: Calendar.day_of_week()

  @doc """
  Calculates the day of the year of a given `date`. Available since Elixir 1.8.0.
  """
  @spec day_of_year(Calendar.date()) :: Calendar.day()

  @doc """
  Returns the number of days in the given `date` month. Available since Elixir 1.4.0.
  """
  @spec days_in_month(Calendar.date()) :: Calendar.day()

  @doc """
  Calculates the difference between two dates, in a full number of days. Available since Elixir 1.5.0.
  """
  @spec diff(Calendar.date(), Calendar.date()) :: integer

  @doc """
  Calculates a date that is the last day of the month for the given `date`. Available since Elixir 1.11.0.
  """
  @spec end_of_month(Calendar.date()) :: t()

  @doc """
  Calculates a date that is the last day of the week for the given `date`. Available since Elixir 1.11.0.
  """
  @spec end_of_week(Calendar.date(), starting_on :: :default | atom) :: Date.t()

  @doc """
  Converts an Erlang date tuple but raises for invalid dates.
  """
  @spec from_erl!(:calendar.date(), Calendar.calendar()) :: t

  @doc """
  Converts an Erlang date tuple to a `Date` struct.
  """
  @spec from_erl(:calendar.date(), Calendar.calendar()) :: {:ok, t} | {:error, atom}

  @doc """
  Converts a number of gregorian days to a `Date` struct. Available since Elixir 1.11.0.
  """
  @spec from_gregorian_days(integer(), Calendar.calendar()) :: t

  @doc """
  Parses the extended "Dates" format described by [ISO 8601:2019](https://en.wikipedia.org/wiki/ISO_8601).
  """
  @spec from_iso8601!(String.t(), Calendar.calendar()) :: t

  @doc """
  Parses the extended "Dates" format described by [ISO 8601:2019](https://en.wikipedia.org/wiki/ISO_8601).
  """
  @spec from_iso8601(String.t(), Calendar.calendar()) :: {:ok, t} | {:error, atom}

  @doc """
  Returns `true` if the year in the given `date` is a leap year. Available since Elixir 1.4.0.
  """
  @spec leap_year?(Calendar.date()) :: boolean()

  @doc """
  Returns the number of months in the given `date` year. Available since Elixir 1.7.0.
  """
  @spec months_in_year(Calendar.date()) :: Calendar.month()

  @doc """
  Builds a new ISO date. Available since Elixir 1.11.0.
  """
  @spec new!(Calendar.year(), Calendar.month(), Calendar.day(), Calendar.calendar()) :: t

  @doc """
  Calculates the quarter of the year of a given `date`. Available since Elixir 1.8.0.
  """
  @spec quarter_of_year(Calendar.date()) :: non_neg_integer()

  @doc """
  Returns a range of dates. Available since Elixir 1.5.0.
  """
  @spec range(Calendar.date(), Calendar.date()) :: Date.Range.t()

  @doc """
  Shifts given `date` by `duration` according to its calendar. Available since Elixir 1.17.0.
  """
  @spec shift(Calendar.date(), Duration.t() | [unit_pair]) :: t

  @doc """
  Converts the given `date` to an Erlang date tuple.
  """
  @spec to_erl(Calendar.date()) :: :calendar.date()

  @doc """
  Converts a `date` struct to a number of gregorian days. Available since Elixir 1.11.0.
  """
  @spec to_gregorian_days(Calendar.date()) :: integer()

  @doc """
  Converts the given `date` to [ISO 8601:2019](https://en.wikipedia.org/wiki/ISO_8601).
  """
  @spec to_iso8601(Calendar.date(), :extended | :basic) :: String.t()

  @doc """
  Converts the given date to a string according to its calendar.
  """
  @spec to_string(Calendar.date()) :: String.t()

  @doc """
  Returns the current date in UTC. Available since Elixir 1.4.0.
  """
  @spec utc_today(Calendar.calendar()) :: t

  @doc """
  Calculates the year-of-era and era for a given calendar year. Available since Elixir 1.8.0.
  """
  @spec year_of_era(Calendar.date()) :: {Calendar.year(), non_neg_integer()}
end
