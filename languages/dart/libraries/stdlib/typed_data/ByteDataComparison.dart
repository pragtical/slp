import 'dart:typed_data';

/// Range comparison operation on ByteData.
///
/// Available since Dart 3.14.
extension ByteDataComparison {

  /// Whether bytes in a range of this byte data equal corresponding bytes in `other`.
  ///
  /// Compares bytes of this byte data from byte offset `start` (inclusive) to `end` (exclusive) with bytes of `other` starting at byte offset `otherStart`.
  bool rangeEquals(int start, int end, ByteData other, [ int otherStart = 0, ]);

}
