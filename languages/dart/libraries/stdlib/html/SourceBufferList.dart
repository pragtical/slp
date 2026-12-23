import 'dart:html';

/// Use `SourceBufferList` from `dart:html` as a class type.
class SourceBufferList extends EventTarget implements List {

  /// Returns the `index`th element.
  ///
  /// The `index` must be non-negative and less than length. Index zero represents the first element (so `iterable.elementAt(0)` is equivalent to `iterable.first`).
  SourceBuffer elementAt(int index);

  /// The first element.
  ///
  /// Throws a StateError if `this` is empty. Otherwise returns the first element in the iteration order, equivalent to `this.elementAt(0)`.
  SourceBuffer first;

  /// Declared by `dart:html`. Use `SourceBuffer item(int index);` on `SourceBufferList`.
  SourceBuffer item(int index);

  /// The last element.
  ///
  /// Throws a StateError if `this` is empty. Otherwise may iterate through the elements and returns the last one seen. Some iterables may have more efficient ways to find the last element (for example a list can directly access the last element, without iterating through the previous ones).
  SourceBuffer last;

  /// The number of objects in this list.
  ///
  /// The valid indices for a list are `0` through `length - 1`.
  int length;

  /// The object at the given `index` in the list.
  ///
  /// The `index` must be a valid index of this list, which means that `index` must be non-negative and less than length.
  SourceBuffer operator [](int index);

  /// Sets the value at the given `index` in the list to `value`.
  ///
  /// The `index` must be a valid index of this list, which means that `index` must be non-negative and less than length.
  void operator []=(int index, SourceBuffer value);

  /// Checks that this iterable has only one element, and returns that element.
  ///
  /// Throws a StateError if `this` is empty or has more than one element. This operation will not iterate past the second element.
  SourceBuffer single;

}
