defmodule Bitwise do
  @moduledoc """
  A set of functions that perform calculations on bits.
  """

  @doc """
  Calculates the bitwise AND of its arguments.
  """
  @spec band(integer, integer) :: integer

  @doc """
  Calculates the bitwise NOT of the argument.
  """
  @spec bnot(integer) :: integer

  @doc """
  Calculates the bitwise OR of its arguments.
  """
  @spec bor(integer, integer) :: integer

  @doc """
  Calculates the result of an arithmetic left bitshift.
  """
  @spec bsl(integer, integer) :: integer

  @doc """
  Calculates the result of an arithmetic right bitshift.
  """
  @spec bsr(integer, integer) :: integer

  @doc """
  Calculates the bitwise XOR of its arguments.
  """
  @spec bxor(integer, integer) :: integer
end
