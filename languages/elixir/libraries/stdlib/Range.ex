defmodule Range do
  @moduledoc """
  Ranges represent a sequence of zero, one or many, ascending or descending integers with a common difference called step.
  """

  @doc """
  Checks if two ranges are disjoint. Available since Elixir 1.8.0.
  """
  @spec disjoint?(t, t) :: boolean

  @doc """
  Creates a new range.
  """
  @spec new(limit, limit) :: t

  @doc """
  Creates a new range with `step`. Available since Elixir 1.12.0.
  """
  @spec new(limit, limit, step) :: t

  @doc """
  Shifts a range by the given number of steps. Available since Elixir 1.14.0.
  """
  @spec shift(t, integer) :: t

  @doc """
  Returns the size of `range`. Available since Elixir 1.12.0.
  """
  @spec size(t) :: non_neg_integer

  @doc """
  Splits a range in two. Available since Elixir 1.15.0.
  """
  @spec split(t, integer) :: {t, t}

  @doc """
  Converts a range to a list. Available since Elixir 1.15.0.
  """
  @spec to_list(t) :: list(integer)
end
