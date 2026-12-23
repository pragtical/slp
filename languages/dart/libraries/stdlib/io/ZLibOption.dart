import 'dart:io';

/// Exposes ZLib options for input parameters.
///
/// See http://www.zlib.net/manual.html for more documentation.
class ZLibOption {

  /// Default value for ZLibCodec.level and ZLibEncoder.level.
  static const int defaultLevel;

  /// Default value for ZLibCodec.memLevel and ZLibEncoder.memLevel.
  static const int defaultMemLevel;

  /// Default value for ZLibCodec.windowBits, ZLibEncoder.windowBits and ZLibDecoder.windowBits.
  static const int defaultWindowBits;

  /// Maximal value for ZLibCodec.level and ZLibEncoder.level
  static const int maxLevel;

  /// Maximal value for ZLibCodec.memLevel and ZLibEncoder.memLevel.
  static const int maxMemLevel;

  /// Maximal value for ZLibCodec.windowBits, ZLibEncoder.windowBits and ZLibDecoder.windowBits.
  static const int maxWindowBits;

  /// Minimal value for ZLibCodec.level and ZLibEncoder.level.
  static const int minLevel;

  /// Minimal value for ZLibCodec.memLevel and ZLibEncoder.memLevel.
  static const int minMemLevel;

  /// Minimal value for ZLibCodec.windowBits, ZLibEncoder.windowBits and ZLibDecoder.windowBits.
  static const int minWindowBits;

  /// Recommended strategy for normal data
  static const int strategyDefault;

  /// Recommended strategy for data produced by a filter (or predictor)
  static const int strategyFiltered;

  /// This strategy prevents the use of dynamic Huffman codes, allowing for a simpler decoder
  static const int strategyFixed;

  /// Use this strategy to force Huffman encoding only (no string match)
  static const int strategyHuffmanOnly;

  /// Use this strategy to limit match distances to one (run-length encoding)
  static const int strategyRle;

}
