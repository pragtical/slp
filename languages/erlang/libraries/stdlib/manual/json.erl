-doc """
Erlang/OTP stdlib module. Call its exports as `json:Function(Args)`.
""".
-module(json).

  -doc """
  Parses a JSON value from Binary.
  """.
  -spec decode(binary()) -> decode_value().

  -doc """
  Parses a JSON value from Binary.
  """.
  -spec decode(binary(), dynamic(), decoders()) -> {Result :: dynamic(), Acc :: dynamic(), binary()}.

  -doc """
  Continue parsing a stream of bytes of a JSON value.
  """.
  -spec decode_continue(binary() | end_of_input, State :: continuation_state()) -> {Result :: dynamic(), Acc :: dynamic(), binary()} | {continue, continuation_state()}.

  -doc """
  Begin parsing a stream of bytes of a JSON value.
  """.
  -spec decode_start(binary(), dynamic(), decoders()) -> {Result :: dynamic(), Acc :: dynamic(), binary()} | {continue, continuation_state()}.

  -doc """
  Generates JSON corresponding to Term.
  """.
  -spec encode(encode_value()) -> iodata().

  -doc """
  Generates JSON corresponding to Term.
  """.
  -spec encode(dynamic(), encoder()) -> iodata().

  -doc """
  Default encoder for atoms used by json:encode/1.
  """.
  -spec encode_atom(atom(), encoder()) -> iodata().

  -doc """
  Default encoder for binaries as JSON strings used by json:encode/1.
  """.
  -spec encode_binary(binary()) -> iodata().

  -doc """
  Encoder for binaries as JSON strings producing pure-ASCII JSON.
  """.
  -spec encode_binary_escape_all(binary()) -> iodata().

  -doc """
  Default encoder for floats as JSON numbers used by json:encode/1.
  """.
  -spec encode_float(float()) -> iodata().

  -doc """
  Default encoder for integers as JSON numbers used by json:encode/1.
  """.
  -spec encode_integer(integer()) -> iodata().

  -doc """
  Encoder for lists of key-value pairs as JSON objects.
  """.
  -spec encode_key_value_list([{term(), term()}], encoder()) -> iodata().

  -doc """
  Encoder for lists of key-value pairs as JSON objects.
  """.
  -spec encode_key_value_list_checked([{term(), term()}], encoder()) -> iodata().

  -doc """
  Default encoder for lists as JSON arrays used by json:encode/1.
  """.
  -spec encode_list(list(), encoder()) -> iodata().

  -doc """
  Default encoder for maps as JSON objects used by json:encode/1.
  """.
  -spec encode_map(encode_map(dynamic()), encoder()) -> iodata().

  -doc """
  Encoder for maps as JSON objects.
  """.
  -spec encode_map_checked(map(), encoder()) -> iodata().

  -doc """
  Default encoder used by json:encode/1.
  """.
  -spec encode_value(dynamic(), encoder()) -> iodata().

  -doc """
  Generates formatted JSON corresponding to Term.
  """.
  -spec format(Term :: encode_value()) -> iodata().

  -doc """
  Generates formatted JSON corresponding to Term.
  """.
  -spec format(Term :: encode_value(), Opts :: map()) -> iodata(); (Term :: dynamic(), Encoder :: formatter()) -> iodata().

  -doc """
  Generates formatted JSON corresponding to Term.
  """.
  -spec format(Term :: dynamic(), Encoder :: formatter(), Options :: map()) -> iodata().

  -doc """
  Format function for lists of key-value pairs as JSON objects.
  """.
  -spec format_key_value_list([{term(), term()}], Encode :: formatter(), State :: map()) -> iodata().

  -doc """
  Format function for lists of key-value pairs as JSON objects.
  """.
  -spec format_key_value_list_checked([{term(), term()}], Encoder :: formatter(), State :: map()) -> iodata().

  -doc """
  Default format function used by json:format/1.
  """.
  -spec format_value(Value :: dynamic(), Encode :: formatter(), State :: map()) -> iodata().
