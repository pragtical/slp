defmodule Code.Normalizer do
  @moduledoc """
  Normalize quoted expressions for use by the code formatter.
  """

  @doc """
  Wraps literals in the quoted expression to conform to the AST format expected by the formatter.
  """
  @spec normalize(Macro.t(), keyword()) :: Macro.t()
end
