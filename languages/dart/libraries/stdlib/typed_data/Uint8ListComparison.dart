import 'dart:typed_data';

/// Range comparison operation on Uint8List.
///
/// Available since Dart 3.14.
extension Uint8ListComparison {

  /// Whether elements in a range of this list equal corresponding elements in `other`.
  ///
  /// Compares elements of this list from `start` (inclusive) to `end` (exclusive) with elements of `other` starting at `otherStart`.
  bool rangeEquals(int start, int end, Uint8List other, [ int otherStart = 0, ]);

}
