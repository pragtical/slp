## A stream peer that handles GZIP and deflate compression/decompression.
class StreamPeerGZIP extends StreamPeer:

  ## Clears this stream, resetting the internal state.
  func clear() -> void: pass

  ## Finalizes the stream, compressing any buffered chunk left.
  func finish() -> int: pass

  ## Start the stream in compression mode with the given `buffer_size`, if `use_deflate` is `true` uses deflate instead of GZIP.
  func start_compression(use_deflate: bool = false, buffer_size: int = 65535) -> int: pass

  ## Start the stream in decompression mode with the given `buffer_size`, if `use_deflate` is `true` uses deflate instead of GZIP.
  func start_decompression(use_deflate: bool = false, buffer_size: int = 65535) -> int: pass
