defmodule Module.ParallelChecker do
  @moduledoc """
  Coordinate verification of concurrently compiled modules and report compilation warnings.
  """

  @doc """
  Initializes the parallel checker process.
  """
  @spec start_link(start_link_opts()) :: {:ok, cache()}

  @doc """
  Receives pairs of module maps and BEAM binaries.
  """
  @spec verify(cache(), [{module(), Path.t()}]) :: {[warning()], [error()]}
end
