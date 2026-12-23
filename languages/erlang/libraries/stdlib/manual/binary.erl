-doc """
Erlang/OTP stdlib module. Call its exports as `binary:Function(Args)`.
""".
-module(binary).

  -doc """
  Returns the byte at position Pos (zero-based) in binary Subject as an integer.
  Types: `Subject :: binary(), Pos :: non_neg_integer()`.
  """.
  -spec at(Subject, Pos) -> byte().

  -doc """
  Equivalent to bin_to_list(Subject, {0, byte_size(Subject)}).
  Types: `Subject :: binary()`.
  """.
  -spec bin_to_list(Subject) -> [byte()].

  -doc """
  Converts part of Subject to a list of byte/0s, each representing the value of one byte.
  Types: `Subject :: binary(), PosLen :: part()`.
  """.
  -spec bin_to_list(Subject, PosLen) -> [byte()].

  -doc """
  Equivalent to bin_to_list(Subject, {Pos, Len}).
  Types: `Subject :: binary(), Pos :: non_neg_integer(), Len :: integer()`.
  """.
  -spec bin_to_list(Subject, Pos, Len) -> [byte()].

  -doc """
  Builds an internal structure representing a compilation of a search pattern, later to be used in functions match/3, matches/3, split/3, or replace/4.
  Types: `Pattern :: PatternBinary | [PatternBinary, ...], PatternBinary :: nonempty_binary()`.
  """.
  -spec compile_pattern(Pattern) -> cp().

  -doc """
  Creates a copy of Subject.
  Types: `Subject :: binary()`.
  """.
  -spec copy(Subject) -> binary().

  -doc """
  Creates a binary with the content of Subject duplicated N times.
  Types: `Subject :: binary(), N :: non_neg_integer()`.
  """.
  -spec copy(Subject, N) -> binary().

  -doc """
  Decodes a hex-encoded binary into a binary.
  Types: `Bin :: <<_:_*16>>, Bin2 :: binary()`.
  """.
  -spec decode_hex(Bin) -> Bin2.

  -doc """
  Equivalent to decode_unsigned(Subject, big).
  Types: `Subject :: binary(), Unsigned :: non_neg_integer()`.
  """.
  -spec decode_unsigned(Subject) -> Unsigned.

  -doc """
  Converts the binary digit representation, in big endian or little endian, of a positive integer in Subject to an Erlang integer/0.
  Types: `Subject :: binary(), Endianness :: big | little, Unsigned :: non_neg_integer()`.
  """.
  -spec decode_unsigned(Subject, Endianness) -> Unsigned.

  -doc """
  Equivalent to encode_hex(Bin, uppercase).
  Types: `Bin :: binary(), Bin2 :: <<_:_*16>>`.
  """.
  -spec encode_hex(Bin) -> Bin2.

  -doc """
  Encodes a binary into a hex-encoded binary using the specified case for the hexadecimal digits "a" to "f".
  Types: `Bin :: binary(), Case :: lowercase | uppercase, Bin2 :: <<_:_*16>>`.
  """.
  -spec encode_hex(Bin, Case) -> Bin2.

  -doc """
  Equivalent to encode_unsigned(Unsigned, big).
  Types: `Unsigned :: non_neg_integer()`.
  """.
  -spec encode_unsigned(Unsigned) -> binary().

  -doc """
  Converts a non-negative integer into the smallest possible unsigned binary representation, using either big-endian or little-endian format.
  Types: `Unsigned :: non_neg_integer(), Endianness :: big | little`.
  """.
  -spec encode_unsigned(Unsigned, Endianness) -> binary().

  -doc """
  Returns the first byte of binary Subject as an integer.
  Types: `Subject :: binary()`.
  """.
  -spec first(Subject) -> byte().

  -doc """
  Joins a list of binaries together by a specified Separator.
  """.
  -spec join([binary()], binary()) -> binary().

  -doc """
  Returns the last byte of binary Subject as an integer.
  Types: `Subject :: binary()`.
  """.
  -spec last(Subject) -> byte().

  -doc """
  Works exactly as erlang:list_to_binary/1.
  Types: `ByteList :: iolist()`.
  """.
  -spec list_to_bin(ByteList) -> binary().

  -doc """
  Returns the length of the longest common prefix of the binaries in list Binaries.
  Types: `Binaries :: [binary(), ...]`.
  """.
  -spec longest_common_prefix(Binaries) -> non_neg_integer().

  -doc """
  Returns the length of the longest common suffix of the binaries in list Binaries.
  Types: `Binaries :: [binary(), ...]`.
  """.
  -spec longest_common_suffix(Binaries) -> non_neg_integer().

  -doc """
  Equivalent to match(Subject, Pattern, []).
  Types: `Subject :: binary(), Pattern :: PatternBinary | [PatternBinary, ...] | cp(), PatternBinary :: nonempty_binary(), Found :: part()`.
  """.
  -spec match(Subject, Pattern) -> Found | nomatch.

  -doc """
  Searches for the first occurrence of Pattern in Subject and returns the position and length.
  Types: `Subject :: binary(), Pattern :: PatternBinary | [PatternBinary, ...] | cp(), PatternBinary :: nonempty_binary(), Found :: part(), Options :: [Option], Option :: {scope, part()}`.
  """.
  -spec match(Subject, Pattern, Options) -> Found | nomatch.

  -doc """
  Equivalent to matches(Subject, Pattern, []).
  Types: `Subject :: binary(), Pattern :: PatternBinary | [PatternBinary, ...] | cp(), PatternBinary :: nonempty_binary(), Found :: [part()]`.
  """.
  -spec matches(Subject, Pattern) -> Found.

  -doc """
  As match/2, but Subject is searched until exhausted and a list of all non-overlapping parts matching Pattern is returned (in order).
  Types: `Subject :: binary(), Pattern :: PatternBinary | [PatternBinary, ...] | cp(), PatternBinary :: nonempty_binary(), Found :: [part()], Options :: [Option], Option :: {scope, part()}`.
  """.
  -spec matches(Subject, Pattern, Options) -> Found.

  -doc """
  Equivalent to part(Subject, Pos, Len).
  Types: `Subject :: binary(), PosLen :: part()`.
  """.
  -spec part(Subject, PosLen) -> binary().

  -doc """
  Extracts the part of binary Subject described by PosLen.
  Types: `Subject :: binary(), Pos :: non_neg_integer(), Len :: integer()`.
  """.
  -spec part(Subject, Pos, Len) -> binary().

  -doc """
  Get the size of the underlying binary referenced by Binary.
  Types: `Binary :: binary()`.
  """.
  -spec referenced_byte_size(Binary) -> non_neg_integer().

  -doc """
  Equivalent to replace(Subject, Pattern, Replacement, []).
  Types: `Subject :: binary(), Pattern :: PatternBinary | [PatternBinary, ...] | cp(), PatternBinary :: nonempty_binary(), Replacement :: binary() | fun((binary()) -> binary()), Result :: binary()`.
  """.
  -spec replace(Subject, Pattern, Replacement) -> Result.

  -doc """
  Constructs a new binary by replacing the parts in Subject matching Pattern with Replacement if given as a literal binary/0 or with the result of applying Replacement to a matching subpart if given as a fun.
  Types: `Subject :: binary(), Pattern :: PatternBinary | [PatternBinary, ...] | cp(), PatternBinary :: nonempty_binary(), Replacement :: binary() | fun((binary()) -> binary()), Options :: [Option], Option :: global | {scope, part()} | {insert_replaced, InsPos}, InsPos :: OnePos | [OnePos], OnePos :: non_neg_integer(), Result :: binary()`.
  """.
  -spec replace(Subject, Pattern, Replacement, Options) -> Result.

  -doc """
  Equivalent to split(Subject, Pattern, []).
  Types: `Subject :: binary(), Pattern :: PatternBinary | [PatternBinary, ...] | cp(), PatternBinary :: nonempty_binary(), Parts :: [binary()]`.
  """.
  -spec split(Subject, Pattern) -> Parts.

  -doc """
  Splits Subject into a list of binaries based on Pattern.
  Types: `Subject :: binary(), Pattern :: PatternBinary | [PatternBinary, ...] | cp(), PatternBinary :: nonempty_binary(), Options :: [Option], Option :: {scope, part()} | trim | global | trim_all, Parts :: [binary()]`.
  """.
  -spec split(Subject, Pattern, Options) -> Parts.
