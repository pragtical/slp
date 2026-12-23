defmodule Map do
  @moduledoc """
  Maps are the "go to" key-value data structure in Elixir.
  """

  @doc """
  Deletes the entry in `map` for a specific `key`.
  """
  @spec delete(map, key) :: map

  @doc """
  Drops the given `keys` from `map`.
  """
  @spec drop(map, [key]) :: map

  @doc """
  Checks if two maps are equal.
  """
  @spec equal?(map, map) :: boolean

  @doc """
  Fetches the value for a specific `key` in the given `map`, erroring out if `map` doesn't contain `key`.
  """
  @spec fetch!(map, key) :: value

  @doc """
  Fetches the value for a specific `key` in the given `map`.
  """
  @spec fetch(map, key) :: {:ok, value} | :error

  @doc """
  Returns a map containing only those pairs from `map` for which `fun` returns a truthy value. Available since Elixir 1.13.0.
  """
  @spec filter(map, ({key, value} -> as_boolean(term))) :: map

  @doc """
  Builds a map from the given `keys` and the fixed `value`. Available since Elixir 1.14.0.
  """
  @spec from_keys([key], value) :: map

  @doc """
  Converts a `struct` to map.
  """
  @spec from_struct(atom | struct) :: map

  @doc """
  Gets the value for a specific `key` in `map`.
  """
  @spec get(map, key, value) :: value

  @doc """
  Gets the value for a specific `key` in `map`.
  """
  @spec get_lazy(map, key, (-> value)) :: value

  @doc """
  Returns whether the given `key` exists in the given `map`.
  """
  @spec has_key?(map, key) :: boolean

  @doc """
  Intersects two maps, returning a map with the common keys. Available since Elixir 1.15.0.
  """
  @spec intersect(map, map) :: map

  @doc """
  Intersects two maps, returning a map with the common keys and resolving conflicts through a function. Available since Elixir 1.15.0.
  """
  @spec intersect(map, map, (key, value, value -> value)) :: map

  @doc """
  Returns all keys from `map`.
  """
  @spec keys(map) :: [key]

  @doc """
  Merges two maps into one.
  """
  @spec merge(map, map) :: map

  @doc """
  Merges two maps into one, resolving conflicts through the given `fun`.
  """
  @spec merge(map, map, (key, value, value -> value)) :: map

  @doc """
  Creates a map from an `enumerable`.
  """
  @spec new(Enumerable.t()) :: map

  @doc """
  Creates a map from an `enumerable` via the given transformation function.
  """
  @spec new(Enumerable.t(), (term -> {key, value})) :: map

  @doc """
  Removes and returns the value associated with `key` in `map` alongside the updated map, or raises if `key` is not present. Available since Elixir 1.10.0.
  """
  @spec pop!(map, key) :: {value, updated_map :: map}

  @doc """
  Removes the value associated with `key` in `map` and returns the value and the updated map.
  """
  @spec pop(map, key, default) :: {value, updated_map :: map} | {default, map} when default: value

  @doc """
  Lazily returns and removes the value associated with `key` in `map`.
  """
  @spec pop_lazy(map, key, (-> value)) :: {value, map}

  @doc """
  Puts the given `value` under `key` in `map`.
  """
  @spec put(map, key, value) :: map

  @doc """
  Puts the given `value` under `key` unless the entry `key` already exists in `map`.
  """
  @spec put_new(map, key, value) :: map

  @doc """
  Evaluates `fun` and puts the result under `key` in `map` unless `key` is already present.
  """
  @spec put_new_lazy(map, key, (-> value)) :: map

  @doc """
  Returns map excluding the pairs from `map` for which `fun` returns a truthy value. Available since Elixir 1.13.0.
  """
  @spec reject(map, ({key, value} -> as_boolean(term))) :: map

  @doc """
  Puts a value under `key` only if the `key` already exists in `map`. Available since Elixir 1.5.0.
  """
  @spec replace!(map, key, value) :: map

  @doc """
  Puts a value under `key` only if the `key` already exists in `map`. Available since Elixir 1.11.0.
  """
  @spec replace(map, key, value) :: map

  @doc """
  Replaces the value under `key` using the given function only if `key` already exists in `map`. Available since Elixir 1.14.0.
  """
  @spec replace_lazy(map, key, (existing_value :: value -> new_value :: value)) :: map

  @doc """
  Takes all entries corresponding to the given `keys` in `map` and extracts them into a separate map.
  """
  @spec split(map, [key]) :: {map, map}

  @doc """
  Splits the `map` into two maps according to the given function `fun`. Available since Elixir 1.15.0.
  """
  @spec split_with(map, ({key, value} -> as_boolean(term))) :: {map, map}

  @doc """
  Returns a new map with all the key-value pairs in `map` where the key is in `keys`.
  """
  @spec take(map, [key]) :: map

  @doc """
  Converts `map` to a list.
  """
  @spec to_list(map) :: [{term, term}]

  @doc """
  Updates `key` with the given function.
  """
  @spec update!(map, key, (existing_value :: value -> new_value :: value)) :: map

  @doc """
  Returns all values from `map`.
  """
  @spec values(map) :: [value]
end
