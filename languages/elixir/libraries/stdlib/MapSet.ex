defmodule MapSet do
  @moduledoc """
  Functions that work on sets.
  """

  @doc """
  Deletes `value` from `map_set`.
  """
  @spec delete(t(val1), val2) :: t(val1) when val1: value, val2: value

  @doc """
  Returns a set that is `map_set1` without the members of `map_set2`.
  """
  @spec difference(t(val1), t(val2)) :: t(val1) when val1: value, val2: value

  @doc """
  Checks if `map_set1` and `map_set2` have no members in common.
  """
  @spec disjoint?(t, t) :: boolean

  @doc """
  Checks if two sets are equal.
  """
  @spec equal?(t, t) :: boolean

  @doc """
  Filters the set by returning only the elements from `map_set` for which invoking `fun` returns a truthy value. Available since Elixir 1.14.0.
  """
  @spec filter(t(a), (a -> as_boolean(term))) :: t(a) when a: value

  @doc """
  Returns a set containing only members that `map_set1` and `map_set2` have in common.
  """
  @spec intersection(t(val), t(val)) :: t(val) when val: value

  @doc """
  Checks if `map_set` contains `value`.
  """
  @spec member?(t, value) :: boolean

  @doc """
  Creates a set from an enumerable.
  """
  @spec new(Enumerable.t()) :: t

  @doc """
  Creates a set from an enumerable via the transformation function.
  """
  @spec new(Enumerable.t(), (term -> val)) :: t(val) when val: value

  @doc """
  Inserts `value` into `map_set` if `map_set` doesn't already contain it.
  """
  @spec put(t(val), new_val) :: t(val | new_val) when val: value, new_val: value

  @doc """
  Returns a set by excluding the elements from `map_set` for which invoking `fun` returns a truthy value. Available since Elixir 1.14.0.
  """
  @spec reject(t(a), (a -> as_boolean(term))) :: t(a) when a: value

  @doc """
  Returns the number of elements in `map_set`.
  """
  @spec size(t) :: non_neg_integer

  @doc """
  Splits the `map_set` into two `MapSet`s according to the given function `fun`. Available since Elixir 1.15.0.
  """
  @spec split_with(t(a), (a -> as_boolean(term))) :: {t(a), t(a)} when a: value

  @doc """
  Checks if `map_set1`'s members are all contained in `map_set2`.
  """
  @spec subset?(t, t) :: boolean

  @doc """
  Returns a set with elements that are present in only one but not both sets. Available since Elixir 1.14.0.
  """
  @spec symmetric_difference(t(val1), t(val2)) :: t(val1 | val2) when val1: value, val2: value

  @doc """
  Converts `map_set` to a list.
  """
  @spec to_list(t(val)) :: [val] when val: value

  @doc """
  Returns a set containing all members of `map_set1` and `map_set2`.
  """
  @spec union(t(val1), t(val2)) :: t(val1 | val2) when val1: value, val2: value
end
