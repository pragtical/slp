defmodule Kernel.Utils do
  @moduledoc """
  Internal helpers used when expanding Kernel macros.
  """
  @doc """
  Expand a guard expression, validating the arguments available to the generated guard.
  """
  @spec defguard([Macro.t()], Macro.t(), Macro.Env.t()) :: Macro.t()
end
