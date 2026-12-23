defmodule Code.Identifier do
  @moduledoc """
  Classify and format Elixir identifiers for code generation and inspection.
  """

  @doc """
  Checks if the given identifier is a binary op.
  """
  @spec binary_op(atom) :: {:left | :right, precedence :: pos_integer} | :error

  @doc """
  Checks if the given identifier is an unary op.
  """
  @spec unary_op(atom) :: {:non_associative, precedence :: pos_integer} | :error
end
