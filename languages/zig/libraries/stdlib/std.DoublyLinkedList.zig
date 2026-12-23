const std = @import("std");

/// A doubly-linked list has a pair of pointers to both the head and
/// tail of the list. List elements have pointers to both the previous
/// and next elements in the sequence. The list can be traversed both
/// forward and backward. Some operations that take linear O(n) time
/// with a singly-linked list can be done without traversal in constant
/// O(1) time with a doubly-linked list:
///
/// * Removing an element.
/// * Inserting a new element before an existing element.
/// * Pushing or popping an element from the end of the list.
pub const DoublyLinkedList = struct {

  /// This struct contains only the prev and next pointers and not any data
  /// payload. The intended usage is to embed it intrusively into another data
  /// structure and access the data with `@fieldParentPtr`.
  pub const Node = struct {

    /// Field of `std.DoublyLinkedList.Node` with type `?*Node`. Defaults to `null`.
    prev: ?*Node,

    /// Field of `std.DoublyLinkedList.Node` with type `?*Node`. Defaults to `null`.
    next: ?*Node,
  };

  /// Call `std.DoublyLinkedList.insertAfter(list: *DoublyLinkedList, existing_node: *Node, new_node: *Node)`. The result type is `void`.
  pub fn insertAfter(list: *DoublyLinkedList, existing_node: *Node, new_node: *Node) void { unreachable; }

  /// Call `std.DoublyLinkedList.insertBefore(list: *DoublyLinkedList, existing_node: *Node, new_node: *Node)`. The result type is `void`.
  pub fn insertBefore(list: *DoublyLinkedList, existing_node: *Node, new_node: *Node) void { unreachable; }

  /// Concatenate list2 onto the end of list1, removing all entries from the former.
  ///
  /// Arguments:
  ///     list1: the list to concatenate onto
  ///     list2: the list to be concatenated
  pub fn concatByMoving(list1: *DoublyLinkedList, list2: *DoublyLinkedList) void { unreachable; }

  /// Insert a new node at the end of the list.
  ///
  /// Arguments:
  ///     new_node: Pointer to the new node to insert.
  pub fn append(list: *DoublyLinkedList, new_node: *Node) void { unreachable; }

  /// Insert a new node at the beginning of the list.
  ///
  /// Arguments:
  ///     new_node: Pointer to the new node to insert.
  pub fn prepend(list: *DoublyLinkedList, new_node: *Node) void { unreachable; }

  /// Remove a node from the list.
  /// Assumes the node is in the list.
  ///
  /// Arguments:
  ///     node: Pointer to the node to be removed.
  pub fn remove(list: *DoublyLinkedList, node: *const Node) void { unreachable; }

  /// Remove and return a pointer to the last node in the list.
  pub fn popLast(list: *DoublyLinkedList) ?*Node { unreachable; }

  /// Deprecated in favor of `popLast`
  pub const pop = popLast;

  /// Remove and return a pointer to the first node in the list.
  pub fn popFirst(list: *DoublyLinkedList) ?*Node { unreachable; }

  /// Iterate over all nodes, returning the count.
  ///
  /// This operation is O(N). Consider tracking the length separately rather than
  /// computing it.
  pub fn len(list: DoublyLinkedList) usize { unreachable; }
};
