-doc """
Erlang/OTP stdlib module. Call its exports as `zstd:Function(Args)`.
""".
-module(zstd).

  -doc """
  Close a context/0, releasing all referenced resources. After a context/0 is closed it is no longer possible to use it.
  """.
  -spec close(Ctx :: context()) -> ok.

  -doc """
  Equivalent to compress(Data, #{}).
  """.
  -spec compress(iodata()) -> iodata().

  -doc """
  Compress Data using the given compress_parameters/0 or the context/0.
  """.
  -spec compress(Data :: iodata(), Options :: compress_parameters()) -> iodata(); (Data :: iodata(), Ctx :: context()) -> iodata().

  -doc """
  Equivalent to context(Mode, #{}).
  """.
  -spec context(compress | decompress) -> {ok, context()}.

  -doc """
  Create a compression or decompression context.
  """.
  -spec context(compress, Options :: compress_parameters()) -> {ok, context()}; (decompress, Options :: decompress_parameters()) -> {ok, context()}.

  -doc """
  Equivalent to decompress(Data, #{}).
  """.
  -spec decompress(iodata()) -> iodata().

  -doc """
  Decompress Data using the given decompress_parameters/0 or the context/0.
  """.
  -spec decompress(Data :: iodata(), Options :: decompress_parameters()) -> iodata(); (Data :: iodata(), Ctx :: context()) -> iodata().

  -doc """
  Equivalent to dict(Mode, Dict, #{}).
  """.
  -spec dict(Mode :: compress | decompress, Dict :: binary()) -> {ok, dict()}.

  -doc """
  Create a compression or decompression dictionary.
  """.
  -spec dict(compress, Dict :: binary(), #{compressionLevel => compressionLevel()}) -> {ok, dict()}; (decompress, Dict :: binary(), #{}) -> {ok, dict()}.

  -doc """
  Finish compressing/decompressing data.
  Types: `Result :: {done, erlang:iovec()}`.
  """.
  -spec finish(Ctx :: context(), Data :: iodata()) -> Result.

  -doc """
  Flush the compression stream.
  Types: `Result :: {continue, Output :: binary()}`.
  """.
  -spec flush(Ctx :: context()) -> Result.

  -doc """
  Get the dictionary ID of a dictionary or a frame.
  """.
  -spec get_dict_id(DictOrFrame :: dict() | binary()) -> non_neg_integer().

  -doc """
  Get header of a Zstandard compressed frame.
  """.
  -spec get_frame_header(Frame :: iodata()) -> {ok, #{blockSizeMax => non_neg_integer(), checksumFlag => boolean(), dictID => non_neg_integer(), frameContentSize => non_neg_integer(), frameType => 'ZSTD_frame' | 'ZSTD_skippableFrame', headerSize => non_neg_integer(), windowSize => non_neg_integer()}} | {error, unicode:chardata()}.

  -doc """
  Get a parameter from a context/0.
  """.
  -spec get_parameter(Ctx :: context(), Key :: term()) -> Value :: term().

  -doc """
  Reset a context while streaming data, returning it to its original state but keeping all parameters set.
  """.
  -spec reset(Ctx :: context()) -> ok.

  -doc """
  Set a parameter on a context/0.
  """.
  -spec set_parameter(Ctx :: context(), Key :: term(), Value :: term()) -> ok.

  -doc """
  Compress or decompress a stream of data. The last stream of data should be called with finish/2 to complete the compression/decompression.
  Types: `Result :: {continue, Remainder :: erlang:iovec(), Output :: binary()} | {continue, Output :: binary()}`.
  """.
  -spec stream(Ctx :: context(), Data :: iodata()) -> Result.
