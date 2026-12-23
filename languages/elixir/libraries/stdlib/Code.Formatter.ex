defmodule Code.Formatter do
  @moduledoc """
  Convert quoted Elixir code to the algebra document used by the formatter.
  """

  @doc """
  Converts the quoted expression into an algebra document.
  """
  @spec to_algebra(Macro.t(), keyword()) :: Inspect.Algebra.t()
end
