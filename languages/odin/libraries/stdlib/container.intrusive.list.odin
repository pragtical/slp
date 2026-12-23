import "core:container/intrusive/list"


// An intrusive doubly-linked list.
package container_intrusive_list

  // Inserts a new element after another with O(1) time complexity.
  insert_after :: proc(list: ^List, node, after: ^Node)

  // Inserts a new element before another with O(1) time complexity.
  insert_before :: proc(list: ^List, node, before: ^Node)

  // Checks whether the given list does not contain any element.
  is_empty :: proc(list: ^List) -> bool

  // Retrieves the next element in a list and advances the iterator.
  iterate_next :: proc(it: ^Iterator($T)) -> (ptr: ^T, ok: bool)

  // Retrieves the previous element in a list and recede the iterator.
  iterate_prev :: proc(it: ^Iterator($T)) -> (ptr: ^T, ok: bool)

  // Creates an iterator pointing at the specified node of a list.
  iterator_from_node :: proc(node: ^Node, $T: typeid, $field_name: string) -> Iterator(T)

  // Creates an iterator pointing at the head of the given list. For an example, see `iterate_next`.
  iterator_head :: proc(list: List, $T: typeid, $field_name: string) -> Iterator(T)

  // Creates an iterator pointing at the tail of the given list. For an example, see `iterate_prev`.
  iterator_tail :: proc(list: List, $T: typeid, $field_name: string) -> Iterator(T)

  // Moves an element after another with O(1) time complexity.
  move_after :: proc(list: ^List, node, after: ^Node)

  // Moves an element before another with O(1) time complexity.
  move_before :: proc(list: ^List, node, before: ^Node)

  // Removes and returns the element at the back of the list with O(1) time complexity.
  pop_back :: proc(list: ^List) -> ^Node

  // Removes and returns the element at the front of the list with O(1) time complexity.
  pop_front :: proc(list: ^List) -> ^Node

  // Inserts a new element at the back of the list with O(1) time complexity.
  push_back :: proc(list: ^List, node: ^Node)

  // Inserts a new element at the front of the list with O(1) time complexity.
  push_front :: proc(list: ^List, node: ^Node)

  // Removes an element from a list with O(1) time complexity.
  remove :: proc(list: ^List, node: ^Node)

  // Removes from the given list all elements that satisfy a condition with O(N) time complexity.
  remove_by_proc :: proc(list: ^List, to_erase: proc(^Node) -> bool)

  // Removes from the given list all elements that satisfy a condition with O(N) time complexity.
  remove_by_proc_contextless :: proc(list: ^List, to_erase: proc "contextless" (^Node) -> bool)

  // Replaces an element of the list with a new element with O(1) time complexity.
  replace :: proc(list: ^List, old, new: ^Node)

  // Moves all elements of another list after an element with O(1) time complexity, leaving the other list empty.
  splice_after :: proc(list, other: ^List, after: ^Node)

  // Moves all elements of another list before an element with O(1) time complexity, leaving the other list empty.
  splice_before :: proc(list, other: ^List, before: ^Node)

  // Splits off all elements after an element into a new list with O(1) time complexity.
  split_after :: proc(list: ^List, after: ^Node) -> (back: List)

  // Splits off all elements before an element into a new list with O(1) time complexity.
  split_before :: proc(list: ^List, before: ^Node) -> (front: List)
