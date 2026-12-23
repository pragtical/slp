defmodule StringIO do
  @moduledoc """
  Controls an IO device process that wraps a string.
  """

  @doc """
  Stops the IO device and returns the remaining input/output buffers.
  """
  @spec close(pid) :: {:ok, {binary, binary}}

  @doc """
  Returns the current input/output buffers for the given IO device.
  """
  @spec contents(pid) :: {binary, binary}

  @doc """
  Flushes the output buffer and returns its current contents.
  """
  @spec flush(pid) :: binary

  @doc """
  Creates an IO device.
  """
  @spec open(binary, (pid -> res)) :: {:ok, res} when res: var

  @doc """
  Creates an IO device.
  """
  @spec open(binary, open_opts) :: {:ok, pid}

  @doc """
  Creates an IO device. Available since Elixir 1.7.0.
  """
  @spec open(binary, open_opts, (pid -> res)) :: {:ok, res} when res: var
end
