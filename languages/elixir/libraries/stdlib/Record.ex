defmodule Record do
  @moduledoc """
  Module to work with, define, and import records.
  """

  @doc """
  Extracts record information from an Erlang file.
  """
  @spec extract(name :: atom, extract_opts) :: keyword

  @doc """
  Extracts all records information from an Erlang file.
  """
  @spec extract_all(extract_opts) :: [{name :: atom, keyword}]
end
