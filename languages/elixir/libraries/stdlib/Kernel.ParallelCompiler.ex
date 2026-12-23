defmodule Kernel.ParallelCompiler do
  @moduledoc """
  A module responsible for compiling and requiring files in parallel.
  """

  @doc """
  Perform parallel compilation of `collection` with `fun`. Available since Elixir 1.16.0.
  """
  @spec pmap(Enumerable.t(input), (input -> output)) :: [output]
end
