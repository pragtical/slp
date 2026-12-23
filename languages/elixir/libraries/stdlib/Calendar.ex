defmodule Calendar do
  @moduledoc """
  This module defines the responsibilities for working with calendars, dates, times and datetimes in Elixir.
  """

  @doc """
  Returns `true` if two calendars have the same moment of starting a new day, `false` otherwise. Available since Elixir 1.5.0.
  """
  @spec compatible_calendars?(Calendar.calendar(), Calendar.calendar()) :: boolean

  @doc """
  Gets the current time zone database. Available since Elixir 1.8.0.
  """
  @spec get_time_zone_database() :: time_zone_database()

  @doc """
  Sets the current time zone database. Available since Elixir 1.8.0.
  """
  @spec put_time_zone_database(time_zone_database()) :: :ok

  @doc """
  Formats the given date, time, or datetime into a string. Available since Elixir 1.11.0.
  """
  @spec strftime(map(), String.t(), strftime_opts()) :: String.t()
end
