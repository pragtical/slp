defmodule Kernel.ErrorHandler do
  @moduledoc """
  Internal error handler used while compiling modules in parallel.
  """
  @doc """
  Coordinate compilation of a module with the parallel compiler before retrying a dependency.
  """
  @spec ensure_compiled(module, atom, atom, nil | integer()) :: :found | :not_found | :deadlock
  @doc """
  Check whether the module can be loaded before dispatching an unresolved call.
  """
  @spec ensure_loaded(module) :: boolean
  @doc """
  Handle a call to an unavailable function during compilation. The handler can wait for its module to be compiled.
  """
  @spec undefined_function(module, atom, list) :: term
  @doc """
  Handle an unresolved anonymous function while compiling its module.
  """
  @spec undefined_lambda(module, fun, list) :: term
end
