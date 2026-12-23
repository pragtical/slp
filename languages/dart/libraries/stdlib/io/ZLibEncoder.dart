import 'dart:io';

/// The ZLibEncoder encoder is used by ZLibCodec and GZipCodec to compress data.
class ZLibEncoder extends int {

  /// Declared by `dart:io`. Use `ZLibEncoder({ bool gzip = false, int level = ZLibOption.defaultLevel, int windowBits = ZLibOption.defaultWindowBits, int memLevel = ZLibOption.defaultMemLevel, int strategy = ZLibOption.strategyDefault, List<int>? dictionary, bool raw = false, });` on `ZLibEncoder`.
  ZLibEncoder({ bool gzip = false, int level = ZLibOption.defaultLevel, int windowBits = ZLibOption.defaultWindowBits, int memLevel = ZLibOption.defaultMemLevel, int strategy = ZLibOption.strategyDefault, List<int>? dictionary, bool raw = false, });

  /// Convert a list of bytes using the options given to the ZLibEncoder constructor.
  List<int> convert(List<int> bytes);

  /// Initial compression dictionary.
  ///
  /// It should consist of strings (byte sequences) that are likely to be encountered later in the data to be compressed, with the most commonly used strings preferably put towards the end of the dictionary. Using a dictionary is most useful when the data to be compressed is short and can be predicted with good accuracy; the data can then be compressed better than with the default empty dictionary.
  List<int>? dictionary;

  /// When true, `GZip` frames will be added to the compressed data.
  bool gzip;

  /// The compression-level can be set in the range of `-1..9`, with `6` being the default compression level. Levels above `6` will have higher compression rates at the cost of more CPU and memory usage. Levels below `6` will use less CPU and memory at the cost of lower compression rates.
  int level;

  /// Specifies how much memory should be allocated for the internal compression state. `1` uses minimum memory but is slow and reduces compression ratio; `9` uses maximum memory for optimal speed. The default value is `8`.
  ///
  /// The memory requirements for deflate are (in bytes):
  int memLevel;

  /// When true, deflate generates raw data with no zlib header or trailer, and will not compute an adler32 check value
  bool raw;

  /// Start a chunked conversion using the options given to the ZLibEncoder constructor.
  ///
  /// Accepts any `Sink<List<int>>`, but prefers a ByteConversionSink, and converts any other sink to a ByteConversionSink before using it.
  ByteConversionSink startChunkedConversion(Sink<List<int>> sink);

  /// Tunes the compression algorithm. Use the value ZLibOption.strategyDefault for normal data, ZLibOption.strategyFiltered for data produced by a filter (or predictor), ZLibOption.strategyHuffmanOnly to force Huffman encoding only (no string match), or ZLibOption.strategyRle to limit match distances to one (run-length encoding).
  int strategy;

  /// Base two logarithm of the window size (the size of the history buffer). It should be in the range `8..15`. Larger values result in better compression at the expense of memory usage. The default value is `15`
  int windowBits;

}
