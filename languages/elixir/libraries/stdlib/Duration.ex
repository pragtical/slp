defmodule Duration do
  @moduledoc """
  Struct and functions for handling durations.
  """

  @doc """
  Adds units of given durations `d1` and `d2`.
  """
  @spec add(t, t) :: t

  @doc """
  Same as `from_iso8601/1` but raises an `ArgumentError`.
  """
  @spec from_iso8601!(String.t()) :: t

  @doc """
  Parses an [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601#Durations) formatted duration string to a `Duration` struct.
  """
  @spec from_iso8601(String.t()) :: {:ok, t} | {:error, atom}

  @doc """
  Multiplies `duration` units by given `integer`.
  """
  @spec multiply(t, integer) :: t

  @doc """
  Negates `duration` units.
  """
  @spec negate(t) :: t

  @doc """
  Creates a new `Duration` struct from given `unit_pairs`.
  """
  @spec new!(duration()) :: t

  @doc """
  Subtracts units of given durations `d1` and `d2`.
  """
  @spec subtract(t, t) :: t

  @doc """
  Converts the given `duration` to an [ISO 8601-2:2019](https://en.wikipedia.org/wiki/ISO_8601) formatted string.
  """
  @spec to_iso8601(t) :: String.t()

  @doc """
  Converts the given `duration` to a human readable representation. Available since Elixir 1.18.0.
  """
  @spec to_string(t, to_string_opts) :: String.t()
end
