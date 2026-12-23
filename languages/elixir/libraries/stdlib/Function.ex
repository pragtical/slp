defmodule Function do
  @moduledoc """
  A set of functions for working with functions.
  """

  @doc """
  Captures the given function. Available since Elixir 1.7.0.
  """
  @spec capture(module, atom, arity) :: fun

  @doc """
  Returns its input `value`. This function can be passed as an anonymous function to transformation functions. Available since Elixir 1.10.0.
  """
  @spec identity(value) :: value when value: var

  @doc """
  Returns a keyword list with information about a function. Available since Elixir 1.7.0.
  """
  @spec info(fun) :: [{information, term}]

  @doc """
  Returns a specific information about the function. Available since Elixir 1.7.0.
  """
  @spec info(fun, item) :: {item, term} when item: information
end
