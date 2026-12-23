import 'dart:collection';

/// Operations on iterables with nullable elements.
///
/// Available since Dart 3.0.
extension NullableIterableExtensions {

  /// The non-`null` elements of this iterable.
  ///
  /// The same elements as this iterable, except that `null` values are omitted.
  Iterable<T> nonNulls;

}
