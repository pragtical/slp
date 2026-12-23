-doc """
Erlang/OTP stdlib module. Call its exports as `unicode:Function(Args)`.
""".
-module(unicode).

  -doc """
  Checks for a UTF Byte Order Mark (BOM) in the beginning of a binary.
  Types: `Bin :: binary(), Encoding :: latin1 | utf8 | {utf16, endian()} | {utf32, endian()}, Length :: non_neg_integer()`.
  """.
  -spec bom_to_encoding(Bin) -> {Encoding, Length}.

  -doc """
  Returns the Char category.
  """.
  -spec category(char()) -> category().

  -doc """
  Equivalent to characters_to_binary(Data, unicode, unicode).
  Types: `Data :: latin1_chardata() | chardata() | external_chardata(), Result :: binary() | {error, binary(), RestData} | {incomplete, binary(), binary()}, RestData :: latin1_chardata() | chardata() | external_chardata()`.
  """.
  -spec characters_to_binary(Data) -> Result.

  -doc """
  Equivalent to characters_to_binary(Data, InEncoding, unicode).
  Types: `Data :: latin1_chardata() | chardata() | external_chardata(), InEncoding :: encoding(), Result :: binary() | {error, binary(), RestData} | {incomplete, binary(), binary()}, RestData :: latin1_chardata() | chardata() | external_chardata()`.
  """.
  -spec characters_to_binary(Data, InEncoding) -> Result.

  -doc """
  Behaves as characters_to_list/2, but produces a binary instead of a Unicode list.
  Types: `Data :: latin1_chardata() | chardata() | external_chardata(), InEncoding :: encoding(), OutEncoding :: encoding(), Result :: binary() | {error, binary(), RestData} | {incomplete, binary(), binary()}, RestData :: latin1_chardata() | chardata() | external_chardata()`.
  """.
  -spec characters_to_binary(Data, InEncoding, OutEncoding) -> Result.

  -doc """
  Equivalent to characters_to_list(Data, unicode).
  Types: `Data :: latin1_chardata() | chardata() | external_chardata(), Result :: string() | {error, string(), RestData} | {incomplete, string(), binary()}, RestData :: latin1_chardata() | chardata() | external_chardata()`.
  """.
  -spec characters_to_list(Data) -> Result.

  -doc """
  Converts a possibly deep list of integers and binaries into a list of integers representing Unicode characters. The binaries in the input can have characters encoded as one of the following:
  Types: `Data :: latin1_chardata() | chardata() | external_chardata(), InEncoding :: encoding(), Result :: string() | {error, string(), RestData} | {incomplete, string(), binary()}, RestData :: latin1_chardata() | chardata() | external_chardata()`.
  """.
  -spec characters_to_list(Data, InEncoding) -> Result.

  -doc """
  Converts a possibly deep list of characters and binaries into a Normalized Form of canonical equivalent Composed characters according to the Unicode standard.
  """.
  -spec characters_to_nfc_binary(chardata()) -> unicode_binary() | {error, unicode_binary(), chardata()}.

  -doc """
  Converts a possibly deep list of characters and binaries into a Normalized Form of canonical equivalent Composed characters according to the Unicode standard.
  """.
  -spec characters_to_nfc_list(chardata()) -> [char()] | {error, [char()], chardata()}.

  -doc """
  Converts a possibly deep list of characters and binaries into a Normalized Form of canonical equivalent Decomposed characters according to the Unicode standard.
  """.
  -spec characters_to_nfd_binary(chardata()) -> unicode_binary() | {error, unicode_binary(), chardata()}.

  -doc """
  Converts a possibly deep list of characters and binaries into a Normalized Form of canonical equivalent Decomposed characters according to the Unicode standard.
  """.
  -spec characters_to_nfd_list(chardata()) -> [char()] | {error, [char()], chardata()}.

  -doc """
  Converts a possibly deep list of characters and binaries into a Normalized Form of compatibly equivalent Composed characters according to the Unicode standard.
  """.
  -spec characters_to_nfkc_binary(chardata()) -> unicode_binary() | {error, unicode_binary(), chardata()}.

  -doc """
  Converts a possibly deep list of characters and binaries into a Normalized Form of compatibly equivalent Composed characters according to the Unicode standard.
  """.
  -spec characters_to_nfkc_list(chardata()) -> [char()] | {error, [char()], chardata()}.

  -doc """
  Converts a possibly deep list of characters and binaries into a Normalized Form of compatibly equivalent Decomposed characters according to the Unicode standard.
  """.
  -spec characters_to_nfkd_binary(chardata()) -> unicode_binary() | {error, unicode_binary(), chardata()}.

  -doc """
  Converts a possibly deep list of characters and binaries into a Normalized Form of compatibly equivalent Decomposed characters according to the Unicode standard.
  """.
  -spec characters_to_nfkd_list(chardata()) -> [char()] | {error, [char()], chardata()}.

  -doc """
  Creates a UTF Byte Order Mark (BOM) as a binary from the supplied InEncoding.
  Types: `Bin :: binary(), InEncoding :: encoding()`.
  """.
  -spec encoding_to_bom(InEncoding) -> Bin.

  -doc """
  Returns true if Char is an identifier continuation.
  """.
  -spec is_id_continue(char()) -> boolean().

  -doc """
  Returns true if Char is an identifier start.
  """.
  -spec is_id_start(char()) -> boolean().

  -doc """
  Returns true if Char is a whitespace.
  """.
  -spec is_whitespace(char()) -> boolean().
