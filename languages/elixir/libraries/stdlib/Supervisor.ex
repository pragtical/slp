defmodule Supervisor do
  @moduledoc """
  A behaviour module for implementing supervisors.
  """

  @doc """
  Builds and overrides a child specification.
  """
  @spec child_spec(child_spec() | module_spec(), child_spec_overrides()) :: child_spec()

  @doc """
  Returns a map containing count values for the given supervisor.
  """
  @spec count_children(supervisor) :: %{

  @doc """
  Deletes the child specification identified by `child_id`.
  """
  @spec delete_child(supervisor, term()) :: :ok | {:error, error}

  @doc """
  Restarts a child process identified by `child_id`.
  """
  @spec restart_child(supervisor, term()) :: {:ok, child} | {:ok, child, term} | {:error, error}

  @doc """
  Starts a module-based supervisor process with the given `module` and `init_arg`.
  """
  @spec start_link(module, term) :: on_start

  @doc """
  Starts a module-based supervisor process with the given `module` and `init_arg`.
  """
  @spec start_link(module, term, [option]) :: on_start

  @doc """
  Synchronously stops the given supervisor with the given `reason`.
  """
  @spec stop(supervisor, reason :: term, timeout) :: :ok

  @doc """
  Terminates the given child identified by `child_id`.
  """
  @spec terminate_child(supervisor, term()) :: :ok | {:error, :not_found}

  @doc """
  Returns a list with information about all children of the given supervisor.
  """
  @spec which_children(supervisor) :: [
end
