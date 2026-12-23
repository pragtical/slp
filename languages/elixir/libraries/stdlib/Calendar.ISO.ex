defmodule Calendar.ISO do
  @moduledoc """
  The default calendar implementation, a Gregorian calendar following ISO 8601.
  """

  @doc """
  Converts the given date into a iodata. Available since Elixir 1.19.0.
  """
  @spec date_to_iodata(year, month, day, :basic | :extended) :: iodata

  @doc """
  Converts the given date into a string. Available since Elixir 1.4.0.
  """
  @spec date_to_string(year, month, day, :basic | :extended) :: String.t()

  @doc """
  Calculates the day and era from the given `year`, `month`, and `day`. Available since Elixir 1.8.0.
  """
  @spec day_of_era(year, month, day) :: Calendar.day_of_era()

  @doc """
  Calculates the day of the week from the given `year`, `month`, and `day`. Available since Elixir 1.11.0.
  """
  @spec day_of_week(year, month, day, :default | weekday) :: {day_of_week(), 1, 7}

  @doc """
  Calculates the day of the year from the given `year`, `month`, and `day`. Available since Elixir 1.8.0.
  """
  @spec day_of_year(year, month, day) :: day_of_year()

  @doc """
  See `c:Calendar.day_rollover_relative_to_midnight_utc/0` for documentation. Available since Elixir 1.5.0.
  """
  @spec day_rollover_relative_to_midnight_utc() :: {0, 1}

  @doc """
  Returns how many days there are in the given year-month. Available since Elixir 1.4.0.
  """
  @spec days_in_month(year, month) :: 28..31

  @doc """
  Converts the `t:Calendar.iso_days/0` to the first moment of the day. Available since Elixir 1.15.0.
  """
  @spec iso_days_to_beginning_of_day(Calendar.iso_days()) :: Calendar.iso_days()

  @doc """
  Converts the `t:Calendar.iso_days/0` to the last moment of the day. Available since Elixir 1.15.0.
  """
  @spec iso_days_to_end_of_day(Calendar.iso_days()) :: Calendar.iso_days()

  @doc """
  Returns if the given year is a leap year. Available since Elixir 1.3.0.
  """
  @spec leap_year?(year) :: boolean()

  @doc """
  Returns how many months there are in the given year. Available since Elixir 1.7.0.
  """
  @spec months_in_year(year) :: 12

  @doc """
  Converts the `t:Calendar.iso_days/0` format to the datetime format specified by this calendar. Available since Elixir 1.5.0.
  """
  @spec naive_datetime_from_iso_days(Calendar.iso_days()) :: {

  @doc """
  Parses an ISO 8601 formatted duration string to a list of `Duration` compatible unit pairs. Available since Elixir 1.17.0.
  """
  @spec parse_duration(String.t()) :: {:ok, [Duration.unit_pair()]} | {:error, atom}

  @doc """
  Calculates the quarter of the year from the given `year`, `month`, and `day`. Available since Elixir 1.8.0.
  """
  @spec quarter_of_year(year, month, day) :: quarter_of_year()

  @doc """
  Shifts Date by Duration according to its calendar.
  """
  @spec shift_date(year, month, day, Duration.t()) :: {year, month, day}

  @doc """
  Converts a `t:System.time_unit/0` to precision. Available since Elixir 1.15.0.
  """
  @spec time_unit_to_precision(System.time_unit()) :: 0..6

  @doc """
  Determines if the date given is valid according to the proleptic Gregorian calendar. Available since Elixir 1.5.0.
  """
  @spec valid_date?(year, month, day) :: boolean

  @doc """
  Calculates the year and era from the given `year`. Available since Elixir 1.8.0.
  """
  @spec year_of_era(year) :: {1..10_000, era}

  @doc """
  Calendar callback to compute the year and era from the given `year`, `month` and `day`. Available since Elixir 1.13.0.
  """
  @spec year_of_era(year, month, day) :: {1..10_000, era}
end
