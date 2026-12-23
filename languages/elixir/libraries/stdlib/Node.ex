defmodule Node do
  @moduledoc """
  Functions related to VM nodes.
  """

  @doc """
  Establishes a connection to `node`.
  """
  @spec connect(t) :: boolean | :ignored

  @doc """
  Forces the disconnection of a node.
  """
  @spec disconnect(t) :: boolean | :ignored

  @doc """
  Returns the magic cookie of the local node.
  """
  @spec get_cookie() :: atom

  @doc """
  Returns a list of nodes according to argument given.
  """
  @spec list(state | [state]) :: [t]

  @doc """
  Monitors the status of the node.
  """
  @spec monitor(t, boolean) :: true

  @doc """
  Behaves as `monitor/2` except that it allows an extra option to be given, namely `:allow_passive_connect`.
  """
  @spec monitor(t, boolean, [:allow_passive_connect]) :: true

  @doc """
  Tries to set up a connection to node.
  """
  @spec ping(t) :: :pong | :pang

  @doc """
  Sets the magic cookie of `node` to the atom `cookie`.
  """
  @spec set_cookie(t, atom) :: true

  @doc """
  Returns the PID of a new process started by the application of `fun` on `node`. If `node` does not exist, a useless PID is returned.
  """
  @spec spawn(t, (-> any)) :: pid

  @doc """
  Returns the PID of a new process started by the application of `fun` on `node`.
  """
  @spec spawn(t, (-> any), Process.spawn_opts()) :: pid | {pid, reference}

  @doc """
  Returns the PID of a new process started by the application of `module.function(args)` on `node`.
  """
  @spec spawn(t, module, atom, [any]) :: pid

  @doc """
  Returns the PID of a new process started by the application of `module.function(args)` on `node`.
  """
  @spec spawn(t, module, atom, [any], Process.spawn_opts()) :: pid | {pid, reference}

  @doc """
  Returns the PID of a new linked process started by the application of `fun` on `node`.
  """
  @spec spawn_link(t, (-> any)) :: pid

  @doc """
  Returns the PID of a new linked process started by the application of `module.function(args)` on `node`.
  """
  @spec spawn_link(t, module, atom, [any]) :: pid

  @doc """
  Spawns the given function on a node, monitors it and returns its PID and monitoring reference. Available since Elixir 1.14.0.
  """
  @spec spawn_monitor(t, (-> any)) :: {pid, reference}

  @doc """
  Spawns the given module and function passing the given args on a node, monitors it and returns its PID and monitoring reference. Available since Elixir 1.14.0.
  """
  @spec spawn_monitor(t, module, atom, [any]) :: {pid, reference}

  @doc """
  Turns a distributed node into a non-distributed node.
  """
  @spec stop() :: :ok | {:error, :not_allowed | :not_found}
end
