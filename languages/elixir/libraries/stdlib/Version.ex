defmodule Version do
  @moduledoc """
  An exception raised when a version is invalid.
  """

  @doc """
  Compares two versions.
  """
  @spec compare(version, version) :: :gt | :eq | :lt

  @doc """
  Compiles a requirement to an internal representation that may optimize matching.
  """
  @spec compile_requirement(Requirement.t()) :: Requirement.t()
  @doc """
  Precompile a parsed version requirement for repeated matching.
  """
  @spec compile_requirement(t) :: t
  @doc """
  Test the version against a parsed requirement. For example, `Version.match?("1.2.3", "~> 1.2")`.
  """
  @spec match?(t, tuple) :: boolean

  @doc """
  Checks if the given version matches the specification.
  """
  @spec match?(version, requirement, match_opts) :: boolean
  @doc """
  Construct a version requirement from its source and parsed match conditions.
  """
  @spec new(String.t(), [atom | matchable]) :: t

  @doc """
  Parses a version string into a `Version`.
  """
  @spec parse!(String.t()) :: t

  @doc """
  Parses a version string into a `Version` struct.
  """
  @spec parse(String.t()) :: {:ok, t} | :error

  @doc """
  Parses a version requirement string into a `Version.Requirement` struct. Available since Elixir 1.8.0.
  """
  @spec parse_requirement!(String.t()) :: Requirement.t()

  @doc """
  Parses a version requirement string into a `Version.Requirement` struct.
  """
  @spec parse_requirement(String.t()) :: {:ok, Requirement.t()} | :error
  @doc """
  Parse a version constraint into a requirement or return `:error` for invalid syntax.
  """
  @spec parse_requirement(String.t()) :: {:ok, term} | :error

  @doc """
  Converts the given version to a string. Available since Elixir 1.14.0.
  """
  @spec to_string(Version.t()) :: String.t()
end
