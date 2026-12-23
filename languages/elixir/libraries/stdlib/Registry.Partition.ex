defmodule Registry.Partition do
  @moduledoc """
  Manage one partition of a registry, including process monitoring and key ownership.
  """

  @doc """
  Returns the name of the key partition table.
  """
  @spec key_name(atom, non_neg_integer) :: atom

  @doc """
  Returns the name of the pid partition table.
  """
  @spec pid_name(atom, non_neg_integer) :: atom
end
