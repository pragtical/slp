// `compress.zlib` is a small wrapper around `compress.deflate` for working with zlib streams (RFC 1950).
module zlib

  // compress compresses data using the zlib container format.
  pub fn compress(data []u8) ![]u8

  // decompress decompresses zlib-compressed data.
  pub fn decompress(data []u8) ![]u8

  // decompress_with_callback decompresses a zlib stream (RFC 1950) using a callback for chunked delivery.
  // The callback receives chunks of decompressed data and should return the chunk length to continue, or 0 to abort.
  // Returns the total decompressed length.
  pub fn decompress_with_callback(data []u8, cb deflate.ChunkCallback, userdata voidptr) !int
