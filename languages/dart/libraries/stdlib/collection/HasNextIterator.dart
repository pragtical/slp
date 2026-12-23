import 'dart:collection';

/// Wrapper for Iterator providing the pre-Dart 1.0 iterator interface.
///
/// This class should not be used in new code.
class HasNextIterator {

  /// Declared by `dart:collection`. Use `HasNextIterator(Iterator<E> iterator);` on `HasNextIterator`.
  HasNextIterator(Iterator<E> iterator);

  /// Whether the iterator has a next element.
  ///
  /// Should be checked to be `true` before calling next.
  bool hasNext;

  /// Provides the next element of the iterable, and moves past it.
  ///
  /// Must only be used when hasNext is `true`. The value of hasNext can change after calling this method.
  E next();

}
