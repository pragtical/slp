import 'dart:collection';

/// Operations on iterables.
///
/// Available since Dart 3.0.
extension IterableExtensions {

  /// The element at position `index` of this iterable, or `null`.
  ///
  /// The `index` is zero based, and must be non-negative.
  T? elementAtOrNull(int index);

  /// The first element of this iterator, or `null` if the iterable is empty.
  T? firstOrNull;

  /// Pairs of elements of the indices and elements of this iterable.
  ///
  /// The elements are `(0, this.first)` through `(this.length - 1, this.last)`, in index/iteration order.
  Iterable<(int, T)> indexed;

  /// The last element of this iterable, or `null` if the iterable is empty.
  ///
  /// This computation may not be efficient. The last value is potentially found by iterating the entire iterable and temporarily storing every value. The process only iterates the iterable once. If iterating more than once is not a problem, it may be more efficient for some iterables to do:
  T? lastOrNull;

  /// The single element of this iterator, or `null`.
  ///
  /// If the iterator has precisely one element, this is that element. Otherwise, if the iterator has zero elements, or it has two or more, the value is `null`.
  T? singleOrNull;

}
