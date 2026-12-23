-doc """
Erlang/OTP inets module. Call its exports as `http_uri:Function(Args)`.
""".
-module(http_uri).

  -doc """
  Decodes a possibly percent encoded URI part
  Types: `QuotedData :: unicode:chardata(), Data :: unicode:chardata()`.
  """.
  -spec decode(QuotedData) -> Data.

  -doc """
  Performs percent encoding.
  Types: `Data :: unicode:chardata(), QuotedData :: unicode:chardata()`.
  """.
  -spec encode(Data) -> QuotedData.
