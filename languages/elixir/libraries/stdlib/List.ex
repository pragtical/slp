defmodule List do
  @moduledoc """
  Linked lists hold zero, one, or more elements in the chosen order.
  """

  @doc """
  Checks if `list` is a charlist made only of printable ASCII characters. Available since Elixir 1.6.0.
  """
  @spec ascii_printable?([...], limit) :: boolean

  @doc """
  Checks if `list` is a charlist made only of printable ASCII characters. Available since Elixir 1.6.0.
  """
  @spec ascii_printable?([], limit) :: true

  @doc """
  Checks if `list` is a charlist made only of printable ASCII characters. Available since Elixir 1.6.0.
  """
  @spec ascii_printable?(list, 0) :: true

  @doc """
  Deletes the given `element` from the `list`. Returns a new list without the element.
  """
  @spec delete([...], any) :: list

  @doc """
  Deletes the given `element` from the `list`. Returns a new list without the element.
  """
  @spec delete([], any) :: []

  @doc """
  Produces a new list by removing the value at the specified `index`.
  """
  @spec delete_at(list, integer) :: list

  @doc """
  Duplicates the given element `n` times in a list.
  """
  @spec duplicate(any, 0) :: []

  @doc """
  Duplicates the given element `n` times in a list.
  """
  @spec duplicate(elem, pos_integer) :: [elem, ...] when elem: var

  @doc """
  Returns `true` if `list` ends with the given `suffix` list, otherwise returns `false`. Available since Elixir 1.18.0.
  """
  @spec ends_with?([], nonempty_list) :: false

  @doc """
  Returns `true` if `list` ends with the given `suffix` list, otherwise returns `false`. Available since Elixir 1.18.0.
  """
  @spec ends_with?(list, []) :: true

  @doc """
  Returns `true` if `list` ends with the given `suffix` list, otherwise returns `false`. Available since Elixir 1.18.0.
  """
  @spec ends_with?(nonempty_list, nonempty_list) :: boolean

  @doc """
  Returns the first element in `list`. Available since Elixir 1.20.0.
  """
  @spec first!([elem, ...]) :: elem when elem: var

  @doc """
  Returns the first element in `list` or `default` if `list` is empty.
  """
  @spec first([], any) :: any

  @doc """
  Returns the first element in `list` or `default` if `list` is empty.
  """
  @spec first([elem, ...], any) :: elem when elem: var

  @doc """
  Flattens the given `list` of nested lists.
  """
  @spec flatten(deep_list) :: list when deep_list: [any | deep_list]

  @doc """
  Flattens the given `list` of nested lists. The list `tail` will be added at the end of the flattened list.
  """
  @spec flatten(deep_list, [elem]) :: [elem] when elem: var, deep_list: [elem | deep_list]

  @doc """
  Folds (reduces) the given list from the left with a function. Requires an accumulator, which can be any value.
  """
  @spec foldl([elem], acc, (elem, acc -> acc)) :: acc when elem: var, acc: var

  @doc """
  Folds (reduces) the given list from the right with a function. Requires an accumulator, which can be any value.
  """
  @spec foldr([elem], acc, (elem, acc -> acc)) :: acc when elem: var, acc: var

  @doc """
  Returns `true` if `list` is an improper list. Otherwise returns `false`. Available since Elixir 1.8.0.
  """
  @spec improper?(maybe_improper_list) :: boolean

  @doc """
  Returns a list with `value` inserted at the specified `index`.
  """
  @spec insert_at(list, integer, any) :: list

  @doc """
  Receives a `list` of tuples and deletes the first tuple where the element at `position` matches the given `key`. Returns the new list.
  """
  @spec keydelete([tuple], any, non_neg_integer) :: [tuple]

  @doc """
  Receives a list of tuples and returns the first tuple where the element at `position` in the tuple matches the given `key`. Available since Elixir 1.13.0.
  """
  @spec keyfind!([tuple], any, non_neg_integer) :: tuple

  @doc """
  Receives a list of tuples and returns the first tuple where the element at `position` in the tuple matches the given `key`.
  """
  @spec keyfind([tuple], any, non_neg_integer, any) :: any

  @doc """
  Receives a list of tuples and returns `true` if there is a tuple where the element at `position` in the tuple matches the given `key`.
  """
  @spec keymember?([tuple], any, non_neg_integer) :: boolean

  @doc """
  Receives a list of tuples and if the identified element by `key` at `position` exists, it is replaced with `new_tuple`.
  """
  @spec keyreplace([tuple], any, non_neg_integer, tuple) :: [tuple]

  @doc """
  Receives a `list` of tuples and replaces the element identified by `key` at `position` with `new_tuple`.
  """
  @spec keystore([tuple], any, non_neg_integer, tuple) :: [tuple, ...]

  @doc """
  Receives a `list` of tuples and returns the first tuple where the element at `position` in the tuple matches the given `key`, as well as the `list` without found tuple.
  """
  @spec keytake([tuple], any, non_neg_integer) :: {tuple, [tuple]} | nil

  @doc """
  Returns the last element in `list`. Available since Elixir 1.20.0.
  """
  @spec last!([elem, ...]) :: elem when elem: var

  @doc """
  Returns the last element in `list` or `default` if `list` is empty.
  """
  @spec last([], any) :: any

  @doc """
  Returns the last element in `list` or `default` if `list` is empty.
  """
  @spec last([elem, ...], any) :: elem when elem: var

  @doc """
  Returns a keyword list that represents an *edit script*. Available since Elixir 1.4.0.
  """
  @spec myers_difference(list, list) :: [{:eq | :ins | :del, list}]

  @doc """
  Returns a keyword list that represents an *edit script* with nested diffs. Available since Elixir 1.8.0.
  """
  @spec myers_difference(list, list, (term, term -> script | nil)) :: script

  @doc """
  Removes the element at `index` from `list`. Returns `{value, updated_list}`, where `value` is the removed element and `updated_list` is the remaining list. Available since Elixir 1.4.0.
  """
  @spec pop_at(list, integer, any) :: {any, list}

  @doc """
  Returns a list with a replaced value at the specified `index`.
  """
  @spec replace_at(list, integer, any) :: list

  @doc """
  Returns `true` if `list` starts with the given `prefix` list, otherwise returns `false`. Available since Elixir 1.5.0.
  """
  @spec starts_with?([], nonempty_list) :: false

  @doc """
  Returns `true` if `list` starts with the given `prefix` list, otherwise returns `false`. Available since Elixir 1.5.0.
  """
  @spec starts_with?(list, []) :: true

  @doc """
  Returns `true` if `list` starts with the given `prefix` list, otherwise returns `false`. Available since Elixir 1.5.0.
  """
  @spec starts_with?(nonempty_list, nonempty_list) :: boolean

  @doc """
  Converts a list of integers representing Unicode code points, lists or strings into a charlist. Available since Elixir 1.8.0.
  """
  @spec to_charlist(:unicode.charlist()) :: charlist()

  @doc """
  Converts a charlist to an existing atom.
  """
  @spec to_existing_atom(charlist) :: atom

  @doc """
  Converts a charlist to one of the `allowed_atoms` or raises. Available since Elixir 1.21.0.
  """
  @spec to_existing_atom(charlist, nonempty_list(a)) :: a when a: atom()

  @doc """
  Returns the float whose text representation is `charlist`.
  """
  @spec to_float(nonempty_charlist) :: float

  @doc """
  Returns an integer whose text representation is `charlist`.
  """
  @spec to_integer(nonempty_charlist) :: integer

  @doc """
  Returns an integer whose text representation is `charlist` in base `base`.
  """
  @spec to_integer(nonempty_charlist, 2..36) :: integer

  @doc """
  Converts a list of integers representing code points, lists or strings into a string.
  """
  @spec to_string(:unicode.charlist()) :: String.t()

  @doc """
  Converts a list to a tuple.
  """
  @spec to_tuple(list) :: tuple

  @doc """
  Converts a charlist to an existing atom or creates a new one. Available since Elixir 1.21.0.
  """
  @spec to_unsafe_atom(charlist) :: atom

  @doc """
  Returns a list with an updated value at the specified `index`.
  """
  @spec update_at([elem], integer, (elem -> any)) :: list when elem: var

  @doc """
  Wraps `term` in a list if it is not a list.
  """
  @spec wrap(term) :: maybe_improper_list()
end
