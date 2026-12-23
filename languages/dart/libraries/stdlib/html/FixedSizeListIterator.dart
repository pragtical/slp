import 'dart:html';

/// Use `FixedSizeListIterator` from `dart:html` as a class type.
class FixedSizeListIterator implements Iterator {

  /// Declared by `dart:html`. Use `FixedSizeListIterator(List<T> array);` on `FixedSizeListIterator`.
  FixedSizeListIterator(List<T> array);

  /// The current element.
  ///
  /// If the iterator has not yet been moved to the first element (moveNext has not been called yet), or if the iterator has been moved past the last element of the Iterable (moveNext has returned false), then current is unspecified. An Iterator may either throw or return an iterator specific default value in that case.
  T current;

  /// Advances the iterator to the next element of the iteration.
  ///
  /// Should be called before reading current. If the call to `moveNext` returns `true`, then current will contain the next element of the iteration until `moveNext` is called again. If the call returns `false`, there are no further elements and current should not be used any more.
  bool moveNext();

}
