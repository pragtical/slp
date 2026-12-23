// Pure V bzip2 encoder/decoder.
module bzip2

  // compress compresses `src` into a bzip2 byte stream.
  pub fn compress(src []u8, params CompressParams) ![]u8

  // decompress decompresses a bzip2 byte stream.
  pub fn decompress(src []u8, params DecompressParams) ![]u8
  // Options for compress in `compress.bzip2`. Pass to `bzip2.compress()`.
  pub struct CompressParams {
  pub:

    // Valid range is 1..9 (100k to 900k block size).
    block_size int
  }
  // Options for decompress in `compress.bzip2`. Pass to `bzip2.decompress()`.
  pub struct DecompressParams {
  pub:

    // Defaults to `true` when omitted from the `DecompressParams` initializer.
    verify_crc bool
  }
