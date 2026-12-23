defmodule IO.ANSI.Docs do
  @moduledoc """
  Render documentation for a terminal with ANSI formatting.
  """

  @doc """
  The default options used by this module.
  """
  @spec default_options() :: print_opts

  @doc """
  Prints the documentation body `doc` according to `format`.
  """
  @spec print(term(), String.t(), print_opts) :: :ok

  @doc """
  Prints the head of the documentation (i.e. the function signature).
  """
  @spec print_headings([String.t()], print_opts) :: :ok

  @doc """
  Prints documentation metadata (only `delegate_to`, `deprecated`, `guard`, and `since` for now).
  """
  @spec print_metadata(map, print_opts) :: :ok
end
