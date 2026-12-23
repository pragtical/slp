defmodule Base do
  @moduledoc """
  This module provides data encoding and decoding functions according to [RFC 4648](https://tools.ietf.org/html/rfc4648).
  """

  @doc """
  Decodes a base 16 encoded string into a binary string.
  """
  @spec decode16!(binary, case: decode_case) :: binary

  @doc """
  Decodes a base 16 encoded string into a binary string.
  """
  @spec decode16(binary, case: decode_case) :: {:ok, binary} | :error

  @doc """
  Decodes a base 32 encoded string into a binary string.
  """
  @spec decode32!(binary, case: decode_case, padding: boolean) :: binary

  @doc """
  Decodes a base 32 encoded string into a binary string.
  """
  @spec decode32(binary, case: decode_case, padding: boolean) :: {:ok, binary} | :error

  @doc """
  Decodes a base 64 encoded string into a binary string.
  """
  @spec decode64!(binary, ignore: :whitespace, padding: boolean) :: binary

  @doc """
  Decodes a base 64 encoded string into a binary string.
  """
  @spec decode64(binary, ignore: :whitespace, padding: boolean) :: {:ok, binary} | :error

  @doc """
  Encodes a binary string into a base 16 encoded string.
  """
  @spec encode16(binary, case: encode_case) :: binary

  @doc """
  Encodes a binary string into a base 32 encoded string.
  """
  @spec encode32(binary, case: encode_case, padding: boolean) :: binary

  @doc """
  Encodes a binary string into a base 64 encoded string.
  """
  @spec encode64(binary, padding: boolean) :: binary

  @doc """
  Decodes a base 32 encoded string with extended hexadecimal alphabet into a binary string.
  """
  @spec hex_decode32!(binary, case: decode_case, padding: boolean) :: binary

  @doc """
  Decodes a base 32 encoded string with extended hexadecimal alphabet into a binary string.
  """
  @spec hex_decode32(binary, case: decode_case, padding: boolean) :: {:ok, binary} | :error

  @doc """
  Encodes a binary string into a base 32 encoded string with an extended hexadecimal alphabet.
  """
  @spec hex_encode32(binary, case: encode_case, padding: boolean) :: binary

  @doc """
  Checks if a base 32 encoded string with extended hexadecimal alphabet is valid. Available since Elixir 1.19.0.
  """
  @spec hex_valid32?(binary, case: decode_case, padding: boolean) :: boolean

  @doc """
  Decodes a base 64 encoded string with URL and filename safe alphabet into a binary string.
  """
  @spec url_decode64!(binary, ignore: :whitespace, padding: boolean) :: binary

  @doc """
  Decodes a base 64 encoded string with URL and filename safe alphabet into a binary string.
  """
  @spec url_decode64(binary, ignore: :whitespace, padding: boolean) :: {:ok, binary} | :error

  @doc """
  Encodes a binary string into a base 64 encoded string with URL and filename safe alphabet.
  """
  @spec url_encode64(binary, padding: boolean) :: binary

  @doc """
  Validates a base 64 encoded string with URL and filename safe alphabet. Available since Elixir 1.19.0.
  """
  @spec url_valid64?(binary, ignore: :whitespace, padding: boolean) :: boolean

  @doc """
  Checks if a string is a valid base 16 encoded string. Available since Elixir 1.19.0.
  """
  @spec valid16?(binary, case: decode_case) :: boolean

  @doc """
  Checks if a base 32 encoded string is valid. Available since Elixir 1.19.0.
  """
  @spec valid32?(binary, case: decode_case, padding: boolean) :: boolean()

  @doc """
  Validates a base 64 encoded string. Available since Elixir 1.19.0.
  """
  @spec valid64?(binary, ignore: :whitespace, padding: boolean) :: boolean
end
