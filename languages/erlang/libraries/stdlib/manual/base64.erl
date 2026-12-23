-doc """
Erlang/OTP stdlib module. Call its exports as `base64:Function(Args)`.
""".
-module(base64).

  -doc """
  Equivalent to decode(Base64, #{}).
  Types: `Base64 :: base64_string() | base64_binary(), Data :: binary()`.
  """.
  -spec decode(Base64) -> Data.

  -doc """
  Decodes a base64 string encoded using the standard alphabet according to RFC 4648 Section 4 to plain ASCII.
  Types: `Base64 :: base64_string() | base64_binary(), Options :: decode_options(), Data :: binary()`.
  """.
  -spec decode(Base64, Options) -> Data.

  -doc """
  Equivalent to decode_to_string(Data, #{}).
  Types: `Base64 :: base64_string() | base64_binary(), DataString :: byte_string()`.
  """.
  -spec decode_to_string(Base64) -> DataString.

  -doc """
  Equivalent to decode(Base64, Options), but returns a byte_string/0.
  Types: `Base64 :: base64_string() | base64_binary(), Options :: decode_options(), DataString :: byte_string()`.
  """.
  -spec decode_to_string(Base64, Options) -> DataString.

  -doc """
  Equivalent to encode(Data, #{}).
  Types: `Data :: byte_string() | binary(), Base64 :: base64_binary()`.
  """.
  -spec encode(Data) -> Base64.

  -doc """
  Encodes a plain ASCII string into base64 using the alphabet indicated by the mode option. The result is 33% larger than the data.
  Types: `Data :: byte_string() | binary(), Options :: encode_options(), Base64 :: base64_binary()`.
  """.
  -spec encode(Data, Options) -> Base64.

  -doc """
  Equivalent to encode_to_string(Data, #{}).
  Types: `Data :: byte_string() | binary(), Base64String :: base64_string()`.
  """.
  -spec encode_to_string(Data) -> Base64String.

  -doc """
  Equivalent to encode(Data, Options), but returns a byte_string/0.
  Types: `Data :: byte_string() | binary(), Options :: encode_options(), Base64String :: base64_string()`.
  """.
  -spec encode_to_string(Data, Options) -> Base64String.

  -doc """
  Equivalent to mime_decode(Base64, #{}).
  Types: `Base64 :: base64_string() | base64_binary(), Data :: binary()`.
  """.
  -spec mime_decode(Base64) -> Data.

  -doc """
  Decodes a base64 "mime" string encoded using the standard alphabet according to RFC 4648 Section 4 to plain ASCII.
  Types: `Base64 :: base64_string() | base64_binary(), Options :: decode_options(), Data :: binary()`.
  """.
  -spec mime_decode(Base64, Options) -> Data.

  -doc """
  Equivalent to mime_decode_to_string(Data, #{}).
  Types: `Base64 :: base64_string() | base64_binary(), DataString :: byte_string()`.
  """.
  -spec mime_decode_to_string(Base64) -> DataString.

  -doc """
  Equivalent to mime_decode(Base64, Options), but returns a byte_string/0.
  Types: `Base64 :: base64_string() | base64_binary(), Options :: decode_options(), DataString :: byte_string()`.
  """.
  -spec mime_decode_to_string(Base64, Options) -> DataString.
