defmodule DynamicSupervisor do
  @moduledoc """
  A supervisor optimized to only start children dynamically.
  """

  @doc """
  Returns a specification to start a dynamic supervisor under a supervisor. Available since Elixir 1.6.1.
  """
  @spec child_spec([init_option() | GenServer.option()]) :: Supervisor.child_spec()

  @doc """
  Returns a map containing count values for the supervisor. Available since Elixir 1.6.0.
  """
  @spec count_children(Supervisor.supervisor()) :: %{

  @doc """
  Receives a set of `options` that initializes a dynamic supervisor. Available since Elixir 1.6.0.
  """
  @spec init([init_option]) :: {:ok, sup_flags()}

  @doc """
  Starts a supervisor with the given options. Available since Elixir 1.6.0.
  """
  @spec start_link([init_option | GenServer.option()]) :: Supervisor.on_start()

  @doc """
  Starts a module-based supervisor process with the given `module` and `init_arg`. Available since Elixir 1.6.0.
  """
  @spec start_link(module, term, [GenServer.option()]) :: Supervisor.on_start()

  @doc """
  Synchronously stops the given supervisor with the given `reason`. Available since Elixir 1.7.0.
  """
  @spec stop(Supervisor.supervisor(), reason :: term, timeout) :: :ok

  @doc """
  Terminates the given child identified by `pid`. Available since Elixir 1.6.0.
  """
  @spec terminate_child(Supervisor.supervisor(), pid) :: :ok | {:error, :not_found}

  @doc """
  Returns a list with information about all children of the given supervisor. Available since Elixir 1.6.0.
  """
  @spec which_children(Supervisor.supervisor()) :: [
end
