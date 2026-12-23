defmodule Float do
  @moduledoc """
  Functions for working with floating-point numbers.
  """

  @doc """
  Rounds a float to the smallest float greater than or equal to `number`.
  """
  @spec ceil(float, precision_range) :: float

  @doc """
  Rounds a float to the largest float less than or equal to `number`.
  """
  @spec floor(float, precision_range) :: float

  @doc """
  Returns the maximum finite value for a float.
  """
  @spec max_finite() :: float

  @doc """
  Returns the minimum finite value for a float.
  """
  @spec min_finite() :: float

  @doc """
  Parses a binary into a float.
  """
  @spec parse(binary) :: {float, binary} | :error

  @doc """
  Computes `base` raised to power of `exponent`. Available since Elixir 1.12.0.
  """
  @spec pow(float, number) :: float

  @doc """
  Returns a pair of integers whose ratio is exactly equal to the original float and with a positive denominator. Available since Elixir 1.4.0.
  """
  @spec ratio(float) :: {integer, pos_integer}

  @doc """
  Rounds a floating-point value to an arbitrary number of fractional digits (between 0 and 15).
  """
  @spec round(float, precision_range) :: float

  @doc """
  Returns a charlist which corresponds to the shortest text representation of the given float.
  """
  @spec to_charlist(float) :: charlist

  @doc """
  Returns a binary which corresponds to the shortest text representation of the given float.
  """
  @spec to_string(float) :: String.t()
end
