defmodule Access do
  @moduledoc """
  Key-based access to data structures.
  """

  @doc """
  Returns a function that accesses all the elements in a list.
  """
  @spec all() :: access_fun(data :: list, current_value :: list)

  @doc """
  Same as `at/1` except that it raises `Enum.OutOfBoundsError` if the given index is out of bounds. Available since Elixir 1.11.0.
  """
  @spec at!(integer) :: access_fun(data :: list, current_value :: term)

  @doc """
  Returns a function that accesses the element at `index` (zero based) of a list.
  """
  @spec at(integer) :: access_fun(data :: list, current_value :: term)

  @doc """
  Returns a function that accesses the element at the given index in a tuple.
  """
  @spec elem(non_neg_integer) :: access_fun(data :: tuple, current_value :: term)

  @doc """
  Same as `fetch/2` but returns the value directly, or raises a `KeyError` exception if `key` is not found. Available since Elixir 1.10.0.
  """
  @spec fetch!(container, term) :: term

  @doc """
  Fetches the value for the given key in a container (a map, keyword list, or struct that implements the `Access` behaviour).
  """
  @spec fetch(container, term) :: {:ok, term} | :error

  @doc """
  Fetches the value for the given key in a container (a map, keyword list, or struct that implements the `Access` behaviour).
  """
  @spec fetch(nil_container, any) :: :error

  @doc """
  Returns a function that accesses all elements of a list that match the provided predicate. Available since Elixir 1.6.0.
  """
  @spec filter((term -> as_boolean(term))) :: access_fun(data :: list, current_value :: list)

  @doc """
  Returns a function that accesses the first element of a list that matches the provided predicate. Available since Elixir 1.17.0.
  """
  @spec find((term -> as_boolean(term))) :: access_fun(data :: list, current_value :: term)

  @doc """
  Gets the value for the given key in a container (a map, keyword list, or struct that implements the `Access` behaviour).
  """
  @spec get(container, term, term) :: term

  @doc """
  Gets the value for the given key in a container (a map, keyword list, or struct that implements the `Access` behaviour).
  """
  @spec get(nil_container, any, default) :: default when default: var

  @doc """
  Returns a function that accesses the given key in a map/struct/keyword list.
  """
  @spec key!(key) :: access_fun(data :: struct | map | keyword, current_value :: term)

  @doc """
  Returns a function that accesses the given key in a map/struct/keyword list.
  """
  @spec key(key, term) :: access_fun(data :: struct | map | keyword, current_value :: term)

  @doc """
  Removes the entry with a given key from a container (a map, keyword list, or struct that implements the `Access` behaviour).
  """
  @spec pop(data, key) :: {value, data} when data: container

  @doc """
  Returns a function that accesses all items of a list that are within the provided range. Available since Elixir 1.14.
  """
  @spec slice(Range.t()) :: access_fun(data :: list, current_value :: list)

  @doc """
  Returns a function that accesses all values in a map or a keyword list. Available since Elixir 1.19.0.
  """
  @spec values() :: Access.access_fun(data :: map() | keyword(), current_value :: list())
end
