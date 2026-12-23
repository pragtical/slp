-doc """
Erlang/OTP erts module. Call its exports as `zlib:Function(Args)`.
""".
-module(zlib).

  -doc """
  Closes the stream referenced by Z.
  Types: `Z :: zstream()`.
  """.
  -spec close(Z) -> ok.

  -doc """
  Compresses data with zlib headers and checksum.
  Types: `Data :: iodata(), Compressed :: binary()`.
  """.
  -spec compress(Data) -> Compressed.

  -doc """
  Same as deflate(Z, Data, none).
  Types: `Z :: zstream(), Data :: iodata(), Compressed :: iolist()`.
  """.
  -spec deflate(Z, Data) -> Compressed.

  -doc """
  Compresses as much data as possible, and stops when the input buffer becomes empty.
  Types: `Z :: zstream(), Data :: iodata(), Flush :: zflush(), Compressed :: iolist()`.
  """.
  -spec deflate(Z, Data, Flush) -> Compressed.

  -doc """
  Ends the deflate session and cleans all data used.
  Types: `Z :: zstream()`.
  """.
  -spec deflateEnd(Z) -> ok.

  -doc """
  Same as zlib:deflateInit(Z, default).
  Types: `Z :: zstream()`.
  """.
  -spec deflateInit(Z) -> ok.

  -doc """
  Initializes a zlib stream for compression.
  Types: `Z :: zstream(), Level :: zlevel()`.
  """.
  -spec deflateInit(Z, Level) -> ok.

  -doc """
  Initiates a zlib stream for compression.
  Types: `Z :: zstream(), Level :: zlevel(), Method :: zmethod(), WindowBits :: zwindowbits(), MemLevel :: zmemlevel(), Strategy :: zstrategy()`.
  """.
  -spec deflateInit(Z, Level, Method, WindowBits, MemLevel, Strategy) -> ok.

  -doc """
  Dynamically updates the compression level and compression strategy.
  Types: `Z :: zstream(), Level :: zlevel(), Strategy :: zstrategy()`.
  """.
  -spec deflateParams(Z, Level, Strategy) -> ok.

  -doc """
  Equivalent to deflateEnd/1 followed by deflateInit/1,2,6, but does not free and reallocate all the internal compression state.
  Types: `Z :: zstream()`.
  """.
  -spec deflateReset(Z) -> ok.

  -doc """
  Initializes the compression dictionary from the specified byte sequence without producing any compressed output.
  Types: `Z :: zstream(), Dictionary :: iodata(), Adler32 :: non_neg_integer()`.
  """.
  -spec deflateSetDictionary(Z, Dictionary) -> Adler32.

  -doc """
  Uncompresses data with gz headers and checksum.
  Types: `Data :: iodata(), Decompressed :: binary()`.
  """.
  -spec gunzip(Data) -> Decompressed.

  -doc """
  Compresses data with gz headers and checksum.
  Types: `Data :: iodata(), Compressed :: binary()`.
  """.
  -spec gzip(Data) -> Compressed.

  -doc """
  Equivalent to inflate(Z, Data, [])
  Types: `Z :: zstream(), Data :: iodata(), Decompressed :: iolist()`.
  """.
  -spec inflate(Z, Data) -> Decompressed.

  -doc """
  Decompresses as much data as possible. It can introduce some output latency (reading input without producing any output).
  Types: `Z :: zstream(), Data :: iodata(), Options :: [{exception_on_need_dict, boolean()}], Decompressed :: iolist() | {need_dictionary, Adler32 :: non_neg_integer(), Output :: iolist()}`.
  """.
  -spec inflate(Z, Data, Options) -> Decompressed.

  -doc """
  Ends the inflate session and cleans all data used.
  Types: `Z :: zstream()`.
  """.
  -spec inflateEnd(Z) -> ok.

  -doc """
  Returns the decompression dictionary currently in use by the stream.
  Types: `Z :: zstream(), Dictionary :: binary()`.
  """.
  -spec inflateGetDictionary(Z) -> Dictionary.

  -doc """
  Initializes a zlib stream for decompression.
  Types: `Z :: zstream()`.
  """.
  -spec inflateInit(Z) -> ok.

  -doc """
  Initializes a decompression session on zlib stream.
  Types: `Z :: zstream(), WindowBits :: zwindowbits()`.
  """.
  -spec inflateInit(Z, WindowBits) -> ok.

  -doc """
  Equivalent to inflateEnd/1 followed by inflateInit/1, but does not free and reallocate all the internal decompression state. The stream will keep attributes that could have been set by inflateInit/1,2.
  Types: `Z :: zstream()`.
  """.
  -spec inflateReset(Z) -> ok.

  -doc """
  Initializes the decompression dictionary from the specified uncompressed byte sequence.
  Types: `Z :: zstream(), Dictionary :: iodata()`.
  """.
  -spec inflateSetDictionary(Z, Dictionary) -> ok.

  -doc """
  Opens a zlib stream.
  """.
  -spec open() -> zstream().

  -doc """
  Like inflate/2, but returns once it has expanded beyond a small implementation-defined threshold. It's useful when decompressing untrusted input which could have been maliciously crafted to expand until the system runs out of memory.
  Types: `Z :: zstream(), Data :: iodata(), Result :: {continue, Output :: iolist()} | {finished, Output :: iolist()} | {need_dictionary, Adler32 :: non_neg_integer(), Output :: iolist()}`.
  """.
  -spec safeInflate(Z, Data) -> Result.

  -doc """
  Changes the controlling process of Z to Pid, which must be a local process.
  Types: `Z :: zstream(), Pid :: pid()`.
  """.
  -spec set_controlling_process(Z, Pid) -> ok.

  -doc """
  Uncompresses data with zlib headers and checksum.
  Types: `Data :: iodata(), Decompressed :: binary()`.
  """.
  -spec uncompress(Data) -> Decompressed.

  -doc """
  Uncompresses data without zlib headers and checksum.
  Types: `Data :: iodata(), Decompressed :: binary()`.
  """.
  -spec unzip(Data) -> Decompressed.

  -doc """
  Compresses data without zlib headers and checksum.
  Types: `Data :: iodata(), Compressed :: binary()`.
  """.
  -spec zip(Data) -> Compressed.
