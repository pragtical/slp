import 'dart:collection';

/// An entry in a doubly linked list.
///
/// Such an entry contains an element and a link to the previous or next entries, if any.
class DoubleLinkedQueueEntry {

  /// Creates a new entry with the given `element`.
  DoubleLinkedQueueEntry(E element);

  /// Appends the given element `e` as entry just after this entry.
  void append(E e);

  /// The element of the entry in the queue.
  E element;

  /// The next entry, or `null` if there is none.
  DoubleLinkedQueueEntry<E>? nextEntry();

  /// Prepends the given `e` as entry just before this entry.
  void prepend(E e);

  /// The previous entry, or `null` if there is none.
  DoubleLinkedQueueEntry<E>? previousEntry();

  /// Removes this entry from any chain of entries it is part of.
  ///
  /// Returns its element value.
  E remove();

}
