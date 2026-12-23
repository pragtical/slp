defmodule Inspect.Opts do
  @moduledoc """
  Defines the options used by the `Inspect` protocol.
  """

  @doc """
  Sets the default inspect function. Available since Elixir 1.13.0.
  """
  @spec default_inspect_fun((term, t -> Inspect.Algebra.t())) :: :ok

  @doc """
  Returns the default inspect function. Available since Elixir 1.13.0.
  """
  @spec default_inspect_fun() :: (term, t -> Inspect.Algebra.t())

  @doc """
  Builds an `Inspect.Opts` struct. Available since Elixir 1.13.0.
  """
  @spec new([new_opt()]) :: t
end
