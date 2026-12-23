defmodule Tuple do
  @moduledoc """
  Functions for working with tuples.
  """

  @doc """
  Removes an element from a tuple.
  """
  @spec delete_at(tuple, non_neg_integer) :: tuple

  @doc """
  Creates a new tuple.
  """
  @spec duplicate(term, non_neg_integer) :: tuple

  @doc """
  Inserts an element into a tuple.
  """
  @spec insert_at(tuple, non_neg_integer, term) :: tuple

  @doc """
  Computes a product of tuple elements. Available since Elixir 1.12.0.
  """
  @spec product(tuple) :: number()

  @doc """
  Computes a sum of tuple elements. Available since Elixir 1.12.0.
  """
  @spec sum(tuple) :: number()

  @doc """
  Converts a tuple to a list.
  """
  @spec to_list(tuple) :: list
end
