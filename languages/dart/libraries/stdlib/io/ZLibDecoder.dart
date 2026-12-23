import 'dart:io';

/// The ZLibDecoder is used by ZLibCodec and GZipCodec to decompress data.
class ZLibDecoder extends int {

  /// Declared by `dart:io`. Use `ZLibDecoder({ bool gzip = false, int windowBits = ZLibOption.defaultWindowBits, List<int>? dictionary, bool raw = false, });` on `ZLibDecoder`.
  ZLibDecoder({ bool gzip = false, int windowBits = ZLibOption.defaultWindowBits, List<int>? dictionary, bool raw = false, });

  /// Convert a list of bytes using the options given to the ZLibDecoder constructor.
  List<int> convert(List<int> bytes);

  /// Initial compression dictionary.
  ///
  /// It should consist of strings (byte sequences) that are likely to be encountered later in the data to be compressed, with the most commonly used strings preferably put towards the end of the dictionary. Using a dictionary is most useful when the data to be compressed is short and can be predicted with good accuracy; the data can then be compressed better than with the default empty dictionary.
  List<int>? dictionary;

  /// When true, all concatenated compressed data sets in the input are decompressed and concatenated in the output.
  bool gzip;

  /// When true, deflate generates raw data with no zlib header or trailer, and will not compute an adler32 check value
  bool raw;

  /// Start a chunked conversion.
  ///
  /// Accepts any `Sink<List<int>>`, but prefers a ByteConversionSink, and converts any other sink to a ByteConversionSink before using it.
  ByteConversionSink startChunkedConversion(Sink<List<int>> sink);

  /// Base two logarithm of the window size (the size of the history buffer). It should be in the range `8..15`. Larger values result in better compression at the expense of memory usage. The default value is `15`.
  int windowBits;

}
