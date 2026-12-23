import 'dart:collection';

/// A Queue is a collection that can be manipulated at both ends. One can iterate over the elements of a queue through forEach or with an Iterator.
///
/// It is generally not allowed to modify the queue (add or remove entries) while an operation in the queue is being performed, for example during a call to forEach. Modifying the queue while it is being iterated will most likely break the iteration. This goes both for using the iterator directly, or for iterating an `Iterable` returned by a method like map or where.
class Queue implements Iterable {

  /// Creates a queue containing all `elements`.
  ///
  /// The element order in the queue is as if the elements were added using addLast in the order provided by `elements`.iterator.
  Queue.from(Iterable elements);

  /// Creates a queue.
  Queue();

  /// Creates a queue from `elements`.
  ///
  /// The element order in the queue is as if the elements were added using addLast in the order provided by `elements`.iterator.
  Queue.of(Iterable<E> elements);

  /// Adds `value` at the end of the queue.
  void add(E value);

  /// Adds all elements of `iterable` at the end of the queue. The length of the queue is extended by the length of `iterable`.
  void addAll(Iterable<E> iterable);

  /// Adds `value` at the beginning of the queue.
  void addFirst(E value);

  /// Adds `value` at the end of the queue.
  void addLast(E value);

  /// Provides a view of this queue as a queue of `R` instances, if necessary.
  ///
  /// If this queue contains only instances of `R`, all read operations will work correctly. If any operation tries to access an element that is not an instance of `R`, the access will throw instead.
  Queue<R> cast<R>();

  /// Adapts `source` to be a `Queue<T>`.
  ///
  /// Any time the queue would produce an element that is not a `T`, the element access will throw.
  static Queue<T> castFrom<S, T>(Queue<S> source);

  /// Removes all elements in the queue. The size of the queue becomes zero.
  void clear();

  /// Removes a single instance of `value` from the queue.
  ///
  /// Returns `true` if a value was removed, or `false` if the queue contained no element equal to `value`.
  bool remove(Object? value);

  /// Removes and returns the first element of this queue.
  ///
  /// The queue must not be empty when this method is called.
  E removeFirst();

  /// Removes and returns the last element of the queue.
  ///
  /// The queue must not be empty when this method is called.
  E removeLast();

  /// Removes all elements matched by `test` from the queue.
  ///
  /// The `test` function must not throw or modify the queue.
  void removeWhere(bool test( E element ));

  /// Removes all elements not matched by `test` from the queue.
  ///
  /// The `test` function must not throw or modify the queue.
  void retainWhere(bool test( E element ));

}
