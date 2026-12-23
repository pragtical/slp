defmodule Agent do
  @moduledoc """
  Agents are a simple abstraction around state.
  """

  @doc """
  Performs a cast (*fire and forget*) operation on the agent state.
  """
  @spec cast(agent, (state -> state)) :: :ok

  @doc """
  Performs a cast (*fire and forget*) operation on the agent state.
  """
  @spec cast(agent, module, atom, [term]) :: :ok

  @doc """
  Gets an agent value via the given anonymous function.
  """
  @spec get(agent, (state -> a), timeout) :: a when a: var

  @doc """
  Gets an agent value via the given function.
  """
  @spec get(agent, module, atom, [term], timeout) :: term

  @doc """
  Gets and updates the agent state in one operation via the given anonymous function.
  """
  @spec get_and_update(agent, (state -> {a, state}), timeout) :: a when a: var

  @doc """
  Gets and updates the agent state in one operation via the given function.
  """
  @spec get_and_update(agent, module, atom, [term], timeout) :: term

  @doc """
  Starts an agent process without links (outside of a supervision tree).
  """
  @spec start((-> term), GenServer.options()) :: on_start

  @doc """
  Starts an agent without links with the given module, function, and arguments.
  """
  @spec start(module, atom, [term], GenServer.options()) :: on_start

  @doc """
  Starts an agent linked to the current process with the given function.
  """
  @spec start_link((-> term), GenServer.options()) :: on_start

  @doc """
  Starts an agent linked to the current process.
  """
  @spec start_link(module, atom, [term], GenServer.options()) :: on_start

  @doc """
  Synchronously stops the agent with the given `reason`.
  """
  @spec stop(agent, reason :: term, timeout) :: :ok

  @doc """
  Updates the agent state via the given anonymous function.
  """
  @spec update(agent, (state -> state), timeout) :: :ok

  @doc """
  Updates the agent state via the given function.
  """
  @spec update(agent, module, atom, [term], timeout) :: :ok
end
