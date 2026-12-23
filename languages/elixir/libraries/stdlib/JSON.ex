defmodule JSON do
  @moduledoc """
  JSON encoding and decoding.
  """

  @doc """
  Decodes the given JSON but raises an exception in case of errors.
  """
  @spec decode!(binary()) :: term()

  @doc """
  Decodes the given JSON.
  """
  @spec decode(binary()) :: {:ok, term()} | {:error, decode_error_reason()}

  @doc """
  Encodes the given term to JSON as a binary.
  """
  @spec encode!(term(), encoder()) :: binary()

  @doc """
  Encodes the given term to JSON as an iodata.
  """
  @spec encode_to_iodata!(term(), encoder()) :: iodata()

  @doc """
  This is the default encode implementation passed to `encode!/1`.
  """
  @spec protocol_encode(term(), encoder()) :: iodata()
end
