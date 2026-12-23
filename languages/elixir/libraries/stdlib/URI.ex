defmodule URI do
  @moduledoc """
  An exception raised when an error occurs when a `URI` is invalid.
  """

  @doc """
  Appends `path` to the given `uri`. Available since Elixir 1.15.0.
  """
  @spec append_path(t(), String.t()) :: t()

  @doc """
  Appends `query` to the given `uri`. Available since Elixir 1.14.0.
  """
  @spec append_query(t(), binary()) :: t()

  @doc """
  Checks if `character` is a reserved one in a URI.
  """
  @spec char_reserved?(byte) :: boolean

  @doc """
  Checks if `character` is allowed unescaped in a URI.
  """
  @spec char_unescaped?(byte) :: boolean

  @doc """
  Checks if `character` is an unreserved one in a URI.
  """
  @spec char_unreserved?(byte) :: boolean

  @doc """
  Percent-unescapes a URI.
  """
  @spec decode(binary) :: binary

  @doc """
  Decodes `query` into a map.
  """
  @spec decode_query(binary, %{optional(binary) => binary}, :rfc3986 | :www_form) :: %{

  @doc """
  Decodes `string` as "x-www-form-urlencoded".
  """
  @spec decode_www_form(binary) :: binary

  @doc """
  Returns the default port for a given `scheme`.
  """
  @spec default_port(binary) :: nil | non_neg_integer

  @doc """
  Registers the default `port` for the given `scheme`.
  """
  @spec default_port(binary, non_neg_integer) :: :ok

  @doc """
  Percent-encodes all characters that require escaping in `string`.
  """
  @spec encode(binary, (byte -> as_boolean(term))) :: binary

  @doc """
  Encodes `enumerable` into a query string using `encoding`.
  """
  @spec encode_query(Enumerable.t(), :rfc3986 | :www_form) :: binary

  @doc """
  Encodes `string` as "x-www-form-urlencoded".
  """
  @spec encode_www_form(binary) :: binary

  @doc """
  Merges two URIs.
  """
  @spec merge(t | binary, t | binary) :: t

  @doc """
  Similar to `new/1` but raises `URI.Error` if an invalid string is given. Available since Elixir 1.13.0.
  """
  @spec new!(t() | String.t()) :: t()

  @doc """
  Creates a new URI struct by parsing and validating a string or from an existing URI. Available since Elixir 1.13.0.
  """
  @spec new(t() | String.t()) :: {:ok, t()} | {:error, String.t()}

  @doc """
  Parses a URI into its components, without further validation.
  """
  @spec parse(t | binary) :: t

  @doc """
  Returns a stream of two-element tuples representing key-value pairs in the given `query`.
  """
  @spec query_decoder(binary, :rfc3986 | :www_form) :: Enumerable.t()

  @doc """
  Returns the string representation of the given [URI struct](`t:t/0`).
  """
  @spec to_string(t) :: binary
end
