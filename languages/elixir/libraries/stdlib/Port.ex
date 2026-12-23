defmodule Port do
  @moduledoc """
  Functions for interacting with the external world through ports.
  """

  @doc """
  Closes the `port`.
  """
  @spec close(port) :: true

  @doc """
  Sends `data` to the port driver `port`.
  """
  @spec command(port, iodata, [:force | :nosuspend]) :: boolean

  @doc """
  Associates the `port` identifier with a `pid`.
  """
  @spec connect(port, pid) :: true

  @doc """
  Demonitors the monitor identified by the given `reference`. Available since Elixir 1.6.0.
  """
  @spec demonitor(reference, options :: [:flush | :info]) :: boolean

  @doc """
  Returns information about the `port` (or `nil` if the port is closed).
  """
  @spec info(port) :: keyword | nil

  @doc """
  Returns information about a specific field within the `port` (or `nil` if the port is closed).
  """
  @spec info(port, atom) :: {atom, term} | nil

  @doc """
  Starts monitoring the given `port` from the calling process. Available since Elixir 1.6.0.
  """
  @spec monitor(port | {name, node} | name) :: reference when name: atom

  @doc """
  Opens a port given a tuple `name` and a list of `options`.
  """
  @spec open(name, list) :: port
end
