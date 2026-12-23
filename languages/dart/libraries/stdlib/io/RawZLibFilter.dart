import 'dart:io';

/// The RawZLibFilter class provides a low-level interface to zlib.
class RawZLibFilter {

  /// Returns a RawZLibFilter whose process and processed methods compress data.
  RawZLibFilter.deflateFilter({ bool gzip = false, int level = ZLibOption.defaultLevel, int windowBits = ZLibOption.defaultWindowBits, int memLevel = ZLibOption.defaultMemLevel, int strategy = ZLibOption.strategyDefault, List<int>? dictionary, bool raw = false, });

  /// Returns a RawZLibFilter whose process and processed methods decompress data.
  RawZLibFilter.inflateFilter({ bool gzip = false, int windowBits = ZLibOption.defaultWindowBits, List<int>? dictionary, bool raw = false, });

  /// Process a chunk of data.
  ///
  /// This method must only be called when processed returns `null`.
  void process(List<int> data, int start, int end);

  /// Get a chunk of processed data.
  ///
  /// When there are no more data available, processed will return `null`. Set `flush` to `false` for non-final calls to improve performance of some filters.
  List<int>? processed({ bool flush = true, bool end = false, });

}
