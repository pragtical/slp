// `compress.lz` provides pure V implementations of several LZ-family codecs.
module lz

  // Format identifies which LZ-family codec variant to use.
  pub enum Format

  // compress compresses data with the selected LZ format.
  pub fn compress(data []u8, format Format) ![]u8

  // compress_lz4 compresses data using a pure-V LZ4-like stream.
  pub fn compress_lz4(data []u8) ![]u8

  // compress_lz77 compresses data using a pure-V LZ77 style stream.
  pub fn compress_lz77(data []u8) ![]u8

  // compress_lz78 compresses data using a pure-V LZ78 dictionary stream.
  pub fn compress_lz78(data []u8) ![]u8

  // compress_lzjb compresses data using a pure-V LZJB-like stream.
  pub fn compress_lzjb(data []u8) ![]u8

  // compress_lzma compresses data using a pure-V LZMA-like stream.
  pub fn compress_lzma(data []u8) ![]u8

  // compress_lzma2 compresses data using a pure-V LZMA2-like stream.
  pub fn compress_lzma2(data []u8) ![]u8

  // compress_lzss compresses data using a pure-V LZSS style stream.
  pub fn compress_lzss(data []u8) ![]u8

  // compress_lzw compresses data using a pure-V LZW dictionary stream.
  pub fn compress_lzw(data []u8) ![]u8

  // decompress decompresses data with the selected LZ format.
  pub fn decompress(data []u8, format Format) ![]u8

  // decompress_lz4 decompresses data produced by compress_lz4.
  pub fn decompress_lz4(data []u8) ![]u8

  // decompress_lz77 decompresses data produced by compress_lz77.
  pub fn decompress_lz77(data []u8) ![]u8

  // decompress_lz78 decompresses data produced by compress_lz78.
  pub fn decompress_lz78(data []u8) ![]u8

  // decompress_lzjb decompresses data produced by compress_lzjb.
  pub fn decompress_lzjb(data []u8) ![]u8

  // decompress_lzma decompresses data produced by compress_lzma.
  pub fn decompress_lzma(data []u8) ![]u8

  // decompress_lzma2 decompresses data produced by compress_lzma2.
  pub fn decompress_lzma2(data []u8) ![]u8

  // decompress_lzss decompresses data produced by compress_lzss.
  pub fn decompress_lzss(data []u8) ![]u8

  // decompress_lzw decompresses data produced by compress_lzw.
  pub fn decompress_lzw(data []u8) ![]u8

  // format_from_string parses a case-insensitive format name.
  pub fn format_from_string(name string) !Format
