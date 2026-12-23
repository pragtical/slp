defmodule Keyword do
  @moduledoc """
  A keyword list is a list that consists exclusively of two-element tuples.
  """

  @doc """
  Deletes the entries in the keyword list under a specific `key`.
  """
  @spec delete(t, key) :: t

  @doc """
  Deletes the first entry in the keyword list under a specific `key`.
  """
  @spec delete_first(t, key) :: t

  @doc """
  Drops the given `keys` from the keyword list.
  """
  @spec drop(t, [key]) :: t

  @doc """
  Checks if two keywords are equal.
  """
  @spec equal?(t, t) :: boolean

  @doc """
  Fetches the value for specific `key`.
  """
  @spec fetch!(t, key) :: value

  @doc """
  Fetches the value for a specific `key` and returns it in a tuple.
  """
  @spec fetch(t, key) :: {:ok, value} | :error

  @doc """
  Returns a keyword list containing only the entries from `keywords` for which the function `fun` returns a truthy value. Available since Elixir 1.13.0.
  """
  @spec filter(t, ({key, value} -> as_boolean(term))) :: t

  @doc """
  Builds a keyword from the given `keys` and the fixed `value`. Available since Elixir 1.14.0.
  """
  @spec from_keys([key], value) :: t(value)

  @doc """
  Gets the value under the given `key`.
  """
  @spec get(t, key, default) :: value | default

  @doc """
  Gets the value under the given `key`.
  """
  @spec get_lazy(t, key, (-> value)) :: value

  @doc """
  Gets all values under a specific `key`.
  """
  @spec get_values(t, key) :: [value]

  @doc """
  Returns whether a given `key` exists in the given `keywords`.
  """
  @spec has_key?(t, key) :: boolean

  @doc """
  Intersects two keyword lists, returning a keyword with the common keys. Available since Elixir 1.17.0.
  """
  @spec intersect(keyword, keyword, (key, value, value -> value)) :: keyword

  @doc """
  Returns all keys from the keyword list.
  """
  @spec keys(t) :: [key]

  @doc """
  Returns `true` if `term` is a keyword list, otherwise `false`.
  """
  @spec keyword?(term) :: boolean

  @doc """
  Merges two keyword lists into one.
  """
  @spec merge(t, t) :: t

  @doc """
  Merges two keyword lists into one.
  """
  @spec merge(t, t, (key, value, value -> value)) :: t

  @doc """
  Creates a keyword list from an enumerable.
  """
  @spec new(Enumerable.t()) :: t

  @doc """
  Creates a keyword list from an enumerable via the transformation function.
  """
  @spec new(Enumerable.t(), (term -> {key, value})) :: t

  @doc """
  Returns the first value for `key` and removes all associated entries in the keyword list, raising if `key` is not present. Available since Elixir 1.10.0.
  """
  @spec pop!(t, key) :: {value, t}

  @doc """
  Returns the first value for `key` and removes all associated entries in the keyword list.
  """
  @spec pop(t, key, default) :: {value | default, t}

  @doc """
  Returns and removes the first value associated with `key` in the keyword list.
  """
  @spec pop_first(t, key, default) :: {value | default, t}

  @doc """
  Lazily returns the first value for `key` and removes all associated entries in the keyword list.
  """
  @spec pop_lazy(t, key, (-> value)) :: {value, t}

  @doc """
  Returns all values for `key` and removes all associated entries in the keyword list. Available since Elixir 1.10.0.
  """
  @spec pop_values(t, key) :: {[value], t}

  @doc """
  Puts the given `value` under the specified `key`.
  """
  @spec put(t, key, value) :: t

  @doc """
  Puts the given `value` under `key`, unless the entry `key` already exists.
  """
  @spec put_new(t, key, value) :: t

  @doc """
  Evaluates `fun` and puts the result under `key` in keyword list unless `key` is already present.
  """
  @spec put_new_lazy(t, key, (-> value)) :: t

  @doc """
  Returns a keyword list excluding the entries from `keywords` for which the function `fun` returns a truthy value. Available since Elixir 1.13.0.
  """
  @spec reject(t, ({key, value} -> as_boolean(term))) :: t

  @doc """
  Puts a value under `key` only if the `key` already exists in `keywords`. Available since Elixir 1.5.0.
  """
  @spec replace!(t, key, value) :: t

  @doc """
  Puts a value under `key` only if the `key` already exists in `keywords`. Available since Elixir 1.11.0.
  """
  @spec replace(t, key, value) :: t

  @doc """
  Replaces the value under `key` using the given function only if `key` already exists in `keywords`. Available since Elixir 1.14.0.
  """
  @spec replace_lazy(t, key, (existing_value :: value -> new_value :: value)) :: t

  @doc """
  Takes all entries corresponding to the given `keys` and extracts them into a separate keyword list.
  """
  @spec split(t, [key]) :: {t, t}

  @doc """
  Splits the `keywords` into two keyword lists according to the given function `fun`. Available since Elixir 1.15.0.
  """
  @spec split_with(t, ({key, value} -> as_boolean(term))) :: {t, t}

  @doc """
  Takes all entries corresponding to the given `keys` and returns them as a new keyword list.
  """
  @spec take(t, [key]) :: t

  @doc """
  Returns the keyword list itself.
  """
  @spec to_list(t) :: t

  @doc """
  Updates the value under `key` using the given function.
  """
  @spec update!(t, key, (current_value :: value -> new_value :: value)) :: t

  @doc """
  Updates the value under `key` in `keywords` using the given function.
  """
  @spec update(t, key, default :: value, (existing_value :: value -> new_value :: value)) :: t

  @doc """
  Similar to `validate/2` but returns the keyword or raises an error. Available since Elixir 1.13.0.
  """
  @spec validate!(keyword(), values :: [atom() | {atom(), term()}]) :: keyword()

  @doc """
  Returns all values from the keyword list.
  """
  @spec values(t) :: [value]
end
