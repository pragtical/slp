// `compress.gzip` is a module that assists in the compression and decompression of binary data using `gzip` compression.
module gzip

  // compress compresses an array of bytes using gzip and returns the compressed bytes in a new array.
  pub fn compress(data []u8) ![]u8

  // decompress decompresses all gzip members and returns their concatenated bytes in a new array.
  pub fn decompress(data []u8) ![]u8

  // decompress_with_callback decompresses all gzip members (RFC 1952) with chunked callback delivery.
  // The callback receives chunks of decompressed data and should return the chunk length to continue, or 0 to abort.
  // Returns the total decompressed length.
  pub fn decompress_with_callback(data []u8, cb deflate.ChunkCallback, userdata voidptr) !int
