defmodule Task.Supervisor do
  @moduledoc """
  A task supervisor.
  """

  @doc """
  Starts a task that can be awaited on.
  """
  @spec async(Supervisor.supervisor(), (-> any), async_opts) :: Task.t()

  @doc """
  Starts a task that can be awaited on.
  """
  @spec async(Supervisor.supervisor(), module, atom, [term], async_opts) :: Task.t()

  @doc """
  Starts a task that can be awaited on.
  """
  @spec async_nolink(Supervisor.supervisor(), (-> any), async_opts) :: Task.t()

  @doc """
  Starts a task that can be awaited on.
  """
  @spec async_nolink(Supervisor.supervisor(), module, atom, [term], async_opts) :: Task.t()

  @doc """
  Returns all children PIDs except those that are restarting.
  """
  @spec children(Supervisor.supervisor()) :: [pid]

  @doc """
  Starts a new supervisor.
  """
  @spec start_link([option]) :: Supervisor.on_start()

  @doc """
  Terminates the child with the given `pid`.
  """
  @spec terminate_child(Supervisor.supervisor(), pid) :: :ok | {:error, :not_found}
end
