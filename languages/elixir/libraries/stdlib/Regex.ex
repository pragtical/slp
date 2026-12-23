defmodule Regex do
  @moduledoc """
  An exception raised when a regular expression could not be compiled.
  """

  @doc """
  Compiles the regular expression and raises `Regex.CompileError` in case of errors.
  """
  @spec compile!(binary, binary | [term]) :: t

  @doc """
  Compiles the regular expression.
  """
  @spec compile(binary, binary | [term]) :: {:ok, t} | {:error, term}

  @doc """
  Escapes a string to be literally matched in a regex.
  """
  @spec escape(String.t()) :: String.t()

  @doc """
  Imports a `regex` that has been exported, otherwise returns the `regex` unchanged. Available since Elixir 1.20.0.
  """
  @spec import(t) :: t

  @doc """
  Returns a boolean indicating whether there was a match or not.
  """
  @spec match?(t, String.t()) :: boolean

  @doc """
  Returns the given captures as a map or `nil` if no captures are found.
  """
  @spec named_captures(t, String.t(), named_captures_opts) :: map | nil

  @doc """
  Returns a list of names in the regex.
  """
  @spec names(t) :: [String.t()]

  @doc """
  Returns the regex options.
  """
  @spec opts(t) :: [term]

  @doc """
  Returns the underlying `re_pattern` in the regular expression.
  """
  @spec re_pattern(t) :: term

  @doc """
  Runs the regular expression against the given string until the first match. It returns a list with all captures or `nil` if no match occurred.
  """
  @spec run(t, binary) :: nil | [binary]

  @doc """
  Runs the regular expression against the given string until the first match. It returns a list with all captures or `nil` if no match occurred.
  """
  @spec run(t, binary, capture_opts) :: nil | [binary] | [{integer, integer}]

  @doc """
  Same as `run/3` but returns all non-overlapping matches of the regular expression.
  """
  @spec scan(t(), String.t()) :: [[String.t()]]

  @doc """
  Same as `run/3` but returns all non-overlapping matches of the regular expression.
  """
  @spec scan(t(), String.t(), capture_opts) :: [[String.t()]] | [[{integer(), integer()}]]

  @doc """
  Returns the regex source as a binary.
  """
  @spec source(t) :: String.t()

  @doc """
  Splits the given target based on the given pattern and in the given number of parts.
  """
  @spec split(t, String.t(), split_opts) :: [String.t()]

  @doc """
  Returns the pattern as an embeddable string. Available since Elixir 1.19.0.
  """
  @spec to_embed(t, strict: boolean()) :: String.t()
end
