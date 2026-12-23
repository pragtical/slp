defmodule Code.Fragment do
  @moduledoc """
  This module provides conveniences for analyzing fragments of textual code and extract available information whenever possible.
  """

  @doc """
  Returns the list of lines in the given string, preserving their line endings. Available since Elixir 1.19.0.
  """
  @spec lines(String.t()) :: [String.t()]
end
