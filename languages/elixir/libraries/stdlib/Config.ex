defmodule Config do
  @moduledoc """
  A simple keyword-based configuration API.
  """
  @doc """
  Read the environment associated with the currently evaluated configuration.
  """
  @spec __env__!() :: atom()
  @doc """
  Evaluate configuration text with a source path and configuration options. Use the public Config API for application configuration.
  """
  @spec __eval__!(Path.t(), binary(), config_opts) :: {keyword, [Path.t()] | :disabled}
  @doc """
  Import configuration from the path into the current evaluation context.
  """
  @spec __import__!(Path.t()) :: {term, Code.binding()}
  @doc """
  Return the current configuration target. Use `config_target()` in configuration files.
  """
  @spec __target__!() :: atom()

  @doc """
  Configures the given `key` for the given `root_key`. Available since Elixir 1.9.0.
  """
  @spec config(atom(), atom(), term()) :: keyword()

  @doc """
  Configures the given `root_key`. Available since Elixir 1.9.0.
  """
  @spec config(atom(), keyword()) :: keyword()

  @doc """
  Reads the configuration for the given root key. Available since Elixir 1.18.0.
  """
  @spec read_config(atom()) :: keyword() | nil
end
