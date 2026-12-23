defmodule Code.Typespec do
  @moduledoc """
  Inspect types, callbacks and function specifications in compiled modules.
  """

  @doc """
  Returns all callbacks available from the module's BEAM code.
  """
  @spec fetch_callbacks(module | binary) :: {:ok, [tuple]} | :error

  @doc """
  Returns all specs available from the module's BEAM code.
  """
  @spec fetch_specs(module | binary) :: {:ok, [tuple]} | :error

  @doc """
  Returns all types available from the module's BEAM code.
  """
  @spec fetch_types(module | binary) :: {:ok, [tuple]} | :error

  @doc """
  Converts a spec clause back to Elixir quoted expression.
  """
  @spec spec_to_quoted(atom, tuple) :: {atom, keyword, [Macro.t()]}
end
