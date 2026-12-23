import 'dart:typed_data';

/// Range comparison operation on Int16List.
///
/// Available since Dart 3.14.
extension Int16ListComparison {

  /// Whether elements in a range of this list equal corresponding elements in `other`.
  ///
  /// Compares elements of this list from `start` (inclusive) to `end` (exclusive) with elements of `other` starting at `otherStart`.
  bool rangeEquals(int start, int end, Int16List other, [ int otherStart = 0, ]);

}
