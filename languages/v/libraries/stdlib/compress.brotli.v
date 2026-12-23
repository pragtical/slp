// `compress.brotli` compresses and decompresses binary data using Brotli.
module brotli

  // Mode tunes the Brotli encoder for generic, text, or font data.
  pub enum Mode

  // compress compresses data as a Brotli stream and returns the compressed bytes.
  pub fn compress(data []u8, params CompressParams) ![]u8

  // decompress decompresses a Brotli stream and returns the decompressed bytes.
  pub fn decompress(data []u8, _ DecompressParams) ![]u8

  // decompress_with_callback decompresses a Brotli stream and delivers output chunks to `cb`.
  // Returning 0 from `cb` stops decoding before the remaining input is validated.
  pub fn decompress_with_callback(data []u8, cb DecompressCallback, userdata voidptr) !int

  // is_available reports whether both Brotli encoder and decoder libraries can be loaded.
  pub fn is_available() bool

  // CompressParams controls Brotli compression.
  pub struct CompressParams {
  pub:

    // Defaults to `22` when omitted from the `CompressParams` initializer.
    lgwin int
    // Set mode when constructing `CompressParams`. Defaults to `.generic`. Used by `compress()`.
    mode Mode

    // Defaults to `11` when omitted from the `CompressParams` initializer.
    quality int
  }

  // DecompressParams controls Brotli decompression.
  pub struct DecompressParams {
  }

  // DecompressCallback receives decoded chunks and returns the chunk length to continue or 0 to stop.
  pub type DecompressCallback
