defmodule PartitionSupervisor do
  @moduledoc """
  A supervisor that starts multiple partitions of the same child.
  """

  @doc """
  Returns a map containing count values for the supervisor. Available since Elixir 1.14.0.
  """
  @spec count_children(name()) :: %{

  @doc """
  Returns the number of partitions for the partition supervisor. Available since Elixir 1.14.0.
  """
  @spec partitions(name()) :: non_neg_integer()

  @doc """
  Resizes the number of partitions in the PartitionSupervisor. Available since Elixir 1.18.0.
  """
  @spec resize!(name(), non_neg_integer()) :: non_neg_integer()

  @doc """
  Starts a partition supervisor with the given options. Available since Elixir 1.14.0.
  """
  @spec start_link([start_link_option()]) :: Supervisor.on_start()

  @doc """
  Synchronously stops the given partition supervisor with the given `reason`. Available since Elixir 1.14.0.
  """
  @spec stop(name(), reason :: term, timeout) :: :ok

  @doc """
  Returns a list with information about all children of the given supervisor. Available since Elixir 1.14.0.
  """
  @spec which_children(name()) :: [
end
