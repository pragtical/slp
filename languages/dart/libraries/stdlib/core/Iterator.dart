/// An interface for getting items, one at a time, from an object.
///
/// The for-in construct transparently uses `Iterator` to test for the end of the iteration, and to get each item (or element).
class Iterator {

  /// The current element.
  ///
  /// If the iterator has not yet been moved to the first element (moveNext has not been called yet), or if the iterator has been moved past the last element of the Iterable (moveNext has returned false), then current is unspecified. An Iterator may either throw or return an iterator specific default value in that case.
  E current;

  /// Advances the iterator to the next element of the iteration.
  ///
  /// Should be called before reading current. If the call to `moveNext` returns `true`, then current will contain the next element of the iteration until `moveNext` is called again. If the call returns `false`, there are no further elements and current should not be used any more.
  bool moveNext();

}
