defmodule OptionParser do
  @moduledoc """
  An exception raised when parsing an option fails.
  """

  @doc """
  The same as `parse/2` but raises an `OptionParser.ParseError` exception if any invalid options are given.
  """
  @spec parse!(argv, options) :: {parsed, argv}

  @doc """
  Parses `argv` into a keyword list.
  """
  @spec parse(argv, options) :: {parsed, argv, errors}

  @doc """
  The same as `parse_head/2` but raises an `OptionParser.ParseError` exception if any invalid options are given.
  """
  @spec parse_head!(argv, options) :: {parsed, argv}

  @doc """
  Similar to `parse/2` but only parses the head of `argv`; as soon as it finds a non-switch, it stops parsing.
  """
  @spec parse_head(argv, options) :: {parsed, argv, errors}

  @doc """
  Splits a string into `t:argv/0` chunks.
  """
  @spec split(String.t()) :: argv

  @doc """
  Receives a key-value enumerable and converts it to `t:argv/0`.
  """
  @spec to_argv(Enumerable.t(), options) :: argv
end
