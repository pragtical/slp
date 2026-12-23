defmodule Dict do
  @moduledoc """
  Generic API for dictionaries.
  """
  @doc """
  Remove a key, leaving the dictionary unchanged if it is absent. Deprecated. Use `Map` or `Keyword` for new code.
  """
  @spec delete(t, key) :: t
  @doc """
  Remove the listed keys. Ignore missing keys. Deprecated. Use `Map` or `Keyword` for new code.
  """
  @spec drop(t, [key]) :: t
  @doc """
  Return a new empty dictionary of the same kind as the argument. Deprecated. Use `Map` or `Keyword` for new code.
  """
  @spec empty(t) :: t
  @doc """
  Compare the two dictionaries for identical key and value pairs. Deprecated. Use `Map` or `Keyword` for new code.
  """
  @spec equal?(t, t) :: boolean
  @doc """
  Return the stored value or raise `KeyError` if the key is missing. Deprecated. Use `Map` or `Keyword` for new code.
  """
  @spec fetch!(t, key) :: value
  @doc """
  Return `{:ok, value}` or `:error`. This distinguishes a stored nil from a missing key. Deprecated. Use `Map` or `Keyword` for new code.
  """
  @spec fetch(t, key) :: value
  @doc """
  Look up a key, using the supplied default only if it is absent. Deprecated. Use `Map` or `Keyword` for new code.
  """
  @spec get(t, key, value) :: value
  @doc """
  Call the function with the current value, then return the retrieved value and updated dictionary as a pair. Deprecated. Use `Map` or `Keyword` for new code.
  """
  @spec get_and_update(t, key, (value -> {value, value})) :: {value, t}
  @doc """
  Look up a key and invoke the zero-argument fallback only on a miss. Deprecated. Use `Map` or `Keyword` for new code.
  """
  @spec get_lazy(t, key, (-> value)) :: value
  @doc """
  Test whether the dictionary contains the key, even if its value is nil. Deprecated. Use `Map` or `Keyword` for new code.
  """
  @spec has_key?(t, key) :: boolean
  @doc """
  Collect the keys into a list. Do not rely on traversal order. Deprecated. Use `Map` or `Keyword` for new code.
  """
  @spec keys(t) :: [key]
  @doc """
  Combine both dictionaries, preferring the second value on a conflict. Deprecated. Use `Map` or `Keyword` for new code.
  """
  @spec merge(t, t) :: t
  @doc """
  Resolve collisions with a function receiving the key and both values. Deprecated. Use `Map` or `Keyword` for new code.
  """
  @spec merge(t, t, (key, value, value -> value)) :: t
  @doc """
  Return the value and dictionary without the key. Use the default when absent. Deprecated. Use `Map` or `Keyword` for new code.
  """
  @spec pop(t, key, value) :: {value, t}
  @doc """
  Remove the key, calling the fallback to supply the returned value only when missing. Deprecated. Use `Map` or `Keyword` for new code.
  """
  @spec pop_lazy(t, key, (-> value)) :: {value, t}
  @doc """
  Associate a key with a value, replacing any existing binding. Deprecated. Use `Map` or `Keyword` for new code.
  """
  @spec put(t, key, value) :: t
  @doc """
  Set a value only if the key is missing. Deprecated. Use `Map` or `Keyword` for new code.
  """
  @spec put_new(t, key, value) :: t
  @doc """
  Insert the result of a zero-argument function only on a miss. Deprecated. Use `Map` or `Keyword` for new code.
  """
  @spec put_new_lazy(t, key, (-> value)) :: t
  @doc """
  Return the number of entries. Deprecated. Use `Map` or `Keyword` for new code.
  """
  @spec size(t) :: non_neg_integer
  @doc """
  Return two dictionaries containing the requested keys and the remaining keys, respectively. Deprecated. Use `Map` or `Keyword` for new code.
  """
  @spec split(t, [key]) :: {t, t}
  @doc """
  Keep only the listed keys that exist in the dictionary. Deprecated. Use `Map` or `Keyword` for new code.
  """
  @spec take(t, [key]) :: t
  @doc """
  Convert the dictionary to a list of key-value tuples. Deprecated. Use `Map` or `Keyword` for new code.
  """
  @spec to_list(t) :: list
  @doc """
  Report a value that does not implement the dictionary API. Deprecated. Use `Map` or `Keyword` for new code.
  """
  @spec unsupported_dict(t) :: no_return
  @doc """
  Transform an existing value with the function. Raise `KeyError` for a missing key. Deprecated. Use `Map` or `Keyword` for new code.
  """
  @spec update!(t, key, (value -> value)) :: t
  @doc """
  Transform an existing value or insert the supplied initial value on a miss. Deprecated. Use `Map` or `Keyword` for new code.
  """
  @spec update(t, key, value, (value -> value)) :: t
  @doc """
  Collect the stored values into a list, retaining duplicates. Deprecated. Use `Map` or `Keyword` for new code.
  """
  @spec values(t) :: [value]
end
