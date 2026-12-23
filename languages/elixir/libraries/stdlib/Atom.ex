defmodule Atom do
  @moduledoc """
  Atoms are constants whose values are their own name.
  """
  @doc """
  Convert to a list of Unicode code points. Use `to_charlist` in new code.
  """
  @spec to_char_list(atom) :: charlist

  @doc """
  Converts an atom to a charlist.
  """
  @spec to_charlist(atom) :: charlist

  @doc """
  Converts an atom to a string.
  """
  @spec to_string(atom) :: String.t()
end
