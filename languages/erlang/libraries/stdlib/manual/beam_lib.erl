-doc """
Erlang/OTP stdlib module. Call its exports as `beam_lib:Function(Args)`.
""".
-module(beam_lib).

  -doc """
  Reads chunk data for all chunks.
  """.
  -spec all_chunks(beam()) -> {ok, module(), [{chunkid(), dataB()}]} | {error, beam_lib, info_rsn()}.

  -doc """
  Builds a BEAM module (as a binary) from a list of chunks.
  Types: `Chunks :: [{chunkid(), dataB()}], Binary :: binary()`.
  """.
  -spec build_module(Chunks) -> {ok, Binary}.

  -doc """
  Reads chunk data for selected chunks references. The order of the returned list of chunk data is determined by the order of the list of chunks references.
  Types: `Beam :: beam(), ChunkRefs :: [chunkref()]`.
  """.
  -spec chunks(Beam, ChunkRefs) -> {ok, {module(), [chunkdata()]}} | {error, beam_lib, chnk_rsn()}.

  -doc """
  Reads chunk data for selected chunks references. The order of the returned list of chunk data is determined by the order of the list of chunks references.
  Types: `Beam :: beam(), ChunkRefs :: [chunkref()], Options :: [allow_missing_chunks], ChunkResult :: chunkdata() | {ChunkRef :: chunkref(), missing_chunk}`.
  """.
  -spec chunks(Beam, ChunkRefs, Options) -> {ok, {module(), [ChunkResult]}} | {error, beam_lib, chnk_rsn()}.

  -doc """
  Unregisters the crypto key fun and terminates the process holding it, started by crypto_key_fun/1.
  Types: `Result :: undefined | term()`.
  """.
  -spec clear_crypto_key_fun() -> undefined | {ok, Result}.

  -doc """
  Compares the contents of two BEAM files.
  Types: `Beam1 :: beam(), Beam2 :: beam()`.
  """.
  -spec cmp(Beam1, Beam2) -> ok | {error, beam_lib, cmp_rsn()}.

  -doc """
  Compares the BEAM files in two directories.
  Types: `Dir1 :: atom() | file:filename(), Dir2 :: atom() | file:filename(), Only1 :: [file:filename()], Only2 :: [file:filename()], Different :: [{Filename1 :: file:filename(), Filename2 :: file:filename()}], Reason :: {not_a_directory, term()} | info_rsn()`.
  """.
  -spec cmp_dirs(Dir1, Dir2) -> {Only1, Only2, Different} | {error, beam_lib, Reason}.

  -doc """
  Registers an unary fun that is called if beam_lib must read an debug_info chunk that has been encrypted. The fun is held in a process that is started by the function.
  Types: `CryptoKeyFun :: crypto_fun(), Reason :: badfun | exists | term()`.
  """.
  -spec crypto_key_fun(CryptoKeyFun) -> ok | {error, Reason}.

  -doc """
  Compares the BEAM files in two directories as cmp_dirs/2, but the names of files that exist in only one directory or are different are presented on standard output.
  Types: `Dir1 :: atom() | file:filename(), Dir2 :: atom() | file:filename(), Reason :: {not_a_directory, term()} | info_rsn()`.
  """.
  -spec diff_dirs(Dir1, Dir2) -> ok | {error, beam_lib, Reason}.

  -doc """
  For a specified error returned by any function in this module, this function returns a descriptive string of the error in English. For file errors, function file:format_error(Posix) is to be called.
  Types: `Reason :: term()`.
  """.
  -spec format_error(Reason) -> io_lib:chars().

  -doc """
  Returns a list containing some information about a BEAM file as tuples {Item, Info}:
  Types: `Beam :: beam(), InfoPair :: {file, Filename :: beam()} | {binary, Binary :: binary()} | {module, Module :: module()} | {chunks, [{ChunkId :: chunkid(), Pos :: non_neg_integer(), Size :: non_neg_integer()}]}`.
  """.
  -spec info(Beam) -> [InfoPair] | {error, beam_lib, info_rsn()}.

  -doc """
  Calculates an MD5 redundancy check for the code of the module (compilation date and other attributes are not included).
  Types: `Beam :: beam(), MD5 :: binary()`.
  """.
  -spec md5(Beam) -> {ok, {module(), MD5}} | {error, beam_lib, chnk_rsn()}.

  -doc """
  Removes all chunks from a BEAM file except those used by the loader.
  Types: `Beam1 :: beam(), Beam2 :: beam()`.
  """.
  -spec strip(Beam1) -> {ok, {module(), Beam2}} | {error, beam_lib, info_rsn()}.

  -doc """
  Removes all chunks from a BEAM file except those used by the loader or mentioned in AdditionalChunks.
  Types: `Beam1 :: beam(), AdditionalChunks :: [chunkid()], Beam2 :: beam()`.
  """.
  -spec strip(Beam1, AdditionalChunks) -> {ok, {module(), Beam2}} | {error, beam_lib, info_rsn()}.

  -doc """
  Removes all chunks except those used by the loader from Files.
  Types: `Files :: [beam()], Beam :: beam()`.
  """.
  -spec strip_files(Files) -> {ok, [{module(), Beam}]} | {error, beam_lib, info_rsn()}.

  -doc """
  Removes all chunks except those used by the loader or mentioned in AdditionalChunks from Files.
  Types: `Files :: [beam()], AdditionalChunks :: [chunkid()], Beam :: beam()`.
  """.
  -spec strip_files(Files, AdditionalChunks) -> {ok, [{module(), Beam}]} | {error, beam_lib, info_rsn()}.

  -doc """
  Removes all chunks except those used by the loader from the BEAM files of a release.
  Types: `Dir :: atom() | file:filename(), Reason :: {not_a_directory, term()} | info_rsn()`.
  """.
  -spec strip_release(Dir) -> {ok, [{module(), file:filename()}]} | {error, beam_lib, Reason}.

  -doc """
  Removes all chunks except those used by the loader or mentioned in AdditionalChunks.
  Types: `Dir :: atom() | file:filename(), AdditionalChunks :: [chunkid()], Reason :: {not_a_directory, term()} | info_rsn()`.
  """.
  -spec strip_release(Dir, AdditionalChunks) -> {ok, [{module(), file:filename()}]} | {error, beam_lib, Reason}.

  -doc """
  Returns the module version or versions. A version is defined by module attribute -vsn(Vsn).
  Types: `Beam :: beam()`.
  """.
  -spec version(Beam) -> {ok, {module(), [Version :: term()]}} | {error, beam_lib, chnk_rsn()}.
