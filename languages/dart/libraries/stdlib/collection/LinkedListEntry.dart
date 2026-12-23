import 'dart:collection';

/// An object that can be an element in a LinkedList.
///
/// All elements of a `LinkedList` must extend this class. The class provides the internal links that link elements together in the `LinkedList`, and a reference to the linked list itself that an element is currently part of.
class LinkedListEntry {

  /// Declared by `dart:collection`. Use `LinkedListEntry();` on `LinkedListEntry`.
  LinkedListEntry();

  /// Insert an element after this element in this element's linked list.
  ///
  /// This entry must be in a linked list when this method is called. The `entry` must not be in a linked list.
  void insertAfter(E entry);

  /// Insert an element before this element in this element's linked list.
  ///
  /// This entry must be in a linked list when this method is called. The `entry` must not be in a linked list.
  void insertBefore(E entry);

  /// The linked list containing this element.
  ///
  /// The value is `null` if this entry is not currently in any list.
  LinkedList<E>? list;

  /// The successor of this element in its linked list.
  ///
  /// The value is `null` if there is no successor in the linked list, or if this entry is not currently in any list.
  E? next;

  /// The predecessor of this element in its linked list.
  ///
  /// The value is `null` if there is no predecessor in the linked list, or if this entry is not currently in any list.
  E? previous;

  /// Unlink the element from its linked list.
  ///
  /// The entry must currently be in a linked list when this method is called.
  void unlink();

}
