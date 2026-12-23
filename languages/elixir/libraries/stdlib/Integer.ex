defmodule Integer do
  @moduledoc """
  Functions for working with integers.
  """

  @doc """
  Performs a ceiled integer division. Available since Elixir 1.20.0.
  """
  @spec ceil_div(integer, neg_integer | pos_integer) :: integer

  @doc """
  Returns the ordered digits for the given `integer`.
  """
  @spec digits(integer, pos_integer) :: [integer, ...]

  @doc """
  Returns the extended greatest common divisor of the two given integers. Available since Elixir 1.12.0.
  """
  @spec extended_gcd(integer, integer) :: {non_neg_integer, integer, integer}

  @doc """
  Performs a floored integer division. Available since Elixir 1.4.0.
  """
  @spec floor_div(integer, neg_integer | pos_integer) :: integer

  @doc """
  Returns the greatest common divisor of the two given integers. Available since Elixir 1.5.0.
  """
  @spec gcd(integer, integer) :: non_neg_integer

  @doc """
  Computes the modulo remainder of an integer division. Available since Elixir 1.4.0.
  """
  @spec mod(integer, neg_integer | pos_integer) :: integer

  @doc """
  Parses a text representation of an integer.
  """
  @spec parse(binary, 2..36) :: {integer, remainder_of_binary :: binary} | :error

  @doc """
  Counts the number of set bits (1) in the binary representation of a non-negative `integer`. Available since Elixir 1.20.0.
  """
  @spec popcount(non_neg_integer) :: non_neg_integer

  @doc """
  Computes `base` raised to the power of `exponent`. Available since Elixir 1.12.0.
  """
  @spec pow(integer, non_neg_integer) :: integer

  @doc """
  Returns a charlist which corresponds to the text representation of `integer` in the given `base`.
  """
  @spec to_charlist(integer, 2..36) :: charlist

  @doc """
  Returns a binary which corresponds to the text representation of `integer` in the given `base`.
  """
  @spec to_string(integer, 2..36) :: String.t()

  @doc """
  Returns the integer represented by the ordered `digits`.
  """
  @spec undigits([integer], pos_integer) :: integer
end
