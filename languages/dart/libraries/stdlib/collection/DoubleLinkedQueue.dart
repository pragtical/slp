import 'dart:collection';

/// A Queue implementation based on a double-linked list.
///
/// Allows constant time add, remove-at-ends and peek operations.
class DoubleLinkedQueue extends Iterable implements Queue {

  /// Creates a double-linked queue containing all `elements`.
  ///
  /// The element order in the queue is as if the elements were added using addLast in the order provided by `elements`.iterator.
  DoubleLinkedQueue.from(Iterable elements);

  /// Declared by `dart:collection`. Use `DoubleLinkedQueue();` on `DoubleLinkedQueue`.
  DoubleLinkedQueue();

  /// Creates a double-linked queue from `elements`.
  ///
  /// The element order in the queue is as if the elements were added using addLast in the order provided by `elements`.iterator.
  DoubleLinkedQueue.of(Iterable<E> elements);

  /// Adds `value` at the end of the queue.
  void add(E value);

  /// Adds all elements of `iterable` at the end of the queue. The length of the queue is extended by the length of `iterable`.
  void addAll(Iterable<E> iterable);

  /// Adds `value` at the beginning of the queue.
  void addFirst(E value);

  /// Adds `value` at the end of the queue.
  void addLast(E value);

  /// A view of this iterable as an iterable of `R` instances.
  ///
  /// If this iterable only contains instances of `R`, all operations will work correctly. If any operation tries to access an element that is not an instance of `R`, the access will throw instead.
  Queue<R> cast<R>();

  /// Removes all elements in the queue. The size of the queue becomes zero.
  void clear();

  /// The first element.
  ///
  /// Throws a StateError if `this` is empty. Otherwise returns the first element in the iteration order, equivalent to `this.elementAt(0)`.
  E first;

  /// The entry object of the first element in the queue.
  ///
  /// Each element of the queue has an associated DoubleLinkedQueueEntry.
  DoubleLinkedQueueEntry<E>? firstEntry();

  /// Calls `action` for each entry object of this double-linked queue.
  ///
  /// Each element of the queue has an associated DoubleLinkedQueueEntry. This method iterates the entry objects from first to last and calls `action` with each object in turn.
  void forEachEntry(void action( DoubleLinkedQueueEntry<E> element ));

  /// Whether this collection has no elements.
  ///
  /// May be computed by checking if `iterator.moveNext()` returns `false`.
  bool isEmpty;

  /// A new `Iterator` that allows iterating the elements of this `Iterable`.
  ///
  /// Iterable classes may specify the iteration order of their elements (for example List always iterate in index order), or they may leave it unspecified (for example a hash-based Set may iterate in any order).
  _DoubleLinkedQueueIterator<E> iterator;

  /// The last element.
  ///
  /// Throws a StateError if `this` is empty. Otherwise may iterate through the elements and returns the last one seen. Some iterables may have more efficient ways to find the last element (for example a list can directly access the last element, without iterating through the previous ones).
  E last;

  /// The entry object of the last element in the queue.
  ///
  /// Each element of the queue has an associated DoubleLinkedQueueEntry.
  DoubleLinkedQueueEntry<E>? lastEntry();

  /// The number of elements in this Iterable.
  ///
  /// Counting all elements may involve iterating through all elements and can therefore be slow. Some iterables have a more efficient way to find the number of elements. These must override the default implementation of `length`.
  int length;

  /// Removes a single instance of `value` from the queue.
  ///
  /// Returns `true` if a value was removed, or `false` if the queue contained no element equal to `value`.
  bool remove(Object? o);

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

  /// Checks that this iterable has only one element, and returns that element.
  ///
  /// Throws a StateError if `this` is empty or has more than one element. This operation will not iterate past the second element.
  E single;

  /// Returns a string representation of (some of) the elements of `this`.
  ///
  /// Elements are represented by their own `toString` results.
  String toString();

}
