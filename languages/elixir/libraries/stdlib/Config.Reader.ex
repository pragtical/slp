defmodule Config.Reader do
  @moduledoc """
  API for reading config files defined with `Config`.
  """

  @doc """
  Evaluates the configuration `contents` for the given `file`. Available since Elixir 1.11.0.
  """
  @spec eval!(Path.t(), binary, config_opts) :: keyword

  @doc """
  Merges two configurations. Available since Elixir 1.9.0.
  """
  @spec merge(keyword, keyword) :: keyword

  @doc """
  Reads the configuration file. Available since Elixir 1.9.0.
  """
  @spec read!(Path.t(), config_opts) :: keyword

  @doc """
  Reads the given configuration file and returns the configuration with its imports. Available since Elixir 1.9.0.
  """
  @spec read_imports!(Path.t(), config_opts) :: {keyword, [Path.t()]}
end
