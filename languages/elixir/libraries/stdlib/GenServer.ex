defmodule GenServer do
  @moduledoc """
  A behaviour module for implementing the server of a client-server relation.
  """

  @doc """
  Casts all servers locally registered as `name` at the specified nodes.
  """
  @spec abcast([node], name :: atom, term) :: :abcast

  @doc """
  Makes a synchronous call to the `server` and waits for its reply.
  """
  @spec call(server, term, timeout) :: term

  @doc """
  Casts a request to the `server` without waiting for a response.
  """
  @spec cast(server, term) :: :ok

  @doc """
  Replies to a client.
  """
  @spec reply(from, term) :: :ok

  @doc """
  Starts a `GenServer` process without links (outside of a supervision tree).
  """
  @spec start(module, term, options) :: on_start

  @doc """
  Starts a `GenServer` process linked to the current process.
  """
  @spec start_link(module, term, options) :: on_start

  @doc """
  Synchronously stops the server with the given `reason`.
  """
  @spec stop(server, reason :: term, timeout) :: :ok

  @doc """
  Returns the `pid` or `{name, node}` of a GenServer process, `nil` otherwise.
  """
  @spec whereis(server) :: pid | {atom, node} | nil
end
