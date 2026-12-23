defmodule Config.Provider do
  @moduledoc """
  Specifies a provider API that loads configuration during boot.
  """
  @doc """
  Initialize runtime configuration providers and resolve their configuration path before application startup.
  """
  @spec init([{module(), term()}], config_path(), init_opts()) :: config()

  @doc """
  Resolves a `t:config_path/0` to an actual path. Available since Elixir 1.9.0.
  """
  @spec resolve_config_path!(config_path) :: binary

  @doc """
  Validates a `t:config_path/0`. Available since Elixir 1.9.0.
  """
  @spec validate_config_path!(config_path) :: :ok
end
