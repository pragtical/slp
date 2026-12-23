defmodule Task do
  @moduledoc """
  Conveniences for spawning and awaiting tasks.
  """
  @doc """
  Create a process alias for communication with a task.
  """
  @spec __alias__(pid()) :: Task.ref()

  @doc """
  Starts a task that must be awaited on.
  """
  @spec async((-> any)) :: t

  @doc """
  Starts a task that must be awaited on.
  """
  @spec async(module, atom, [term]) :: t

  @doc """
  Returns a stream that runs the given function `fun` concurrently on each element in `enumerable`. Available since Elixir 1.4.0.
  """
  @spec async_stream(Enumerable.t(), (term -> term), [async_stream_option]) :: Enumerable.t()

  @doc """
  Awaits a task reply and returns it.
  """
  @spec await(t, timeout) :: term

  @doc """
  Awaits replies from multiple tasks and returns them. Available since Elixir 1.11.0.
  """
  @spec await_many([t], timeout) :: [term]

  @doc """
  Returns a specification to start a task under a supervisor. Available since Elixir 1.5.0.
  """
  @spec child_spec(term) :: Supervisor.child_spec()

  @doc """
  Starts a task that immediately completes with the given `result`. Available since Elixir 1.13.0.
  """
  @spec completed(any) :: t

  @doc """
  Ignores an existing task. Available since Elixir 1.13.0.
  """
  @spec ignore(t) :: {:ok, term} | {:exit, term} | nil

  @doc """
  Unlinks and shuts down the task, and then checks for a reply.
  """
  @spec shutdown(t, timeout | :brutal_kill) :: {:ok, term} | {:exit, term} | nil

  @doc """
  Starts a task.
  """
  @spec start((-> any)) :: {:ok, pid}

  @doc """
  Starts a task.
  """
  @spec start(module, atom, [term]) :: {:ok, pid}

  @doc """
  Starts a task as part of a supervision tree with the given `fun`.
  """
  @spec start_link((-> any)) :: {:ok, pid}

  @doc """
  Starts a task as part of a supervision tree with the given `module`, `function`, and `args`.
  """
  @spec start_link(module, atom, [term]) :: {:ok, pid}

  @doc """
  Temporarily blocks the caller process waiting for a task reply.
  """
  @spec yield(t, timeout) :: {:ok, term} | {:exit, term} | nil

  @doc """
  Yields to multiple tasks in the given time interval.
  """
  @spec yield_many([t], timeout) :: [{t, {:ok, term} | {:exit, term} | nil}]
end
