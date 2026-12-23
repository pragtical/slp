import 'dart:typed_data';

/// Range comparison operation on Uint64List.
///
/// Available since Dart 3.14.
extension Uint64ListComparison {

  /// Whether elements in a range of this list equal corresponding elements in `other`.
  ///
  /// Compares elements of this list from `start` (inclusive) to `end` (exclusive) with elements of `other` starting at `otherStart`.
  bool rangeEquals(int start, int end, Uint64List other, [ int otherStart = 0, ]);

}
