import "core:container/avl"

// Use `import "core:container/avl"` for avl support. The module provides `destroy`, `find`, `first` and `iterator`.
package container_avl

  // `destroy` de-initializes a tree.
  destroy :: proc(t: ^$T/Tree($Value), call_on_remove: bool = true)

  // `find` finds the value in the tree, and returns the corresponding node or nil if and only if (⟺) the value is not present.
  find :: proc(t: ^$T/Tree($Value), value: Value) -> ^Node(Value)

  // `first` returns the first node in the tree (in-order) or nil if and only if (⟺) the tree is empty.
  first :: proc(t: ^$T/Tree($Value)) -> ^Node(Value)

  // `iterator` returns a tree iterator in the specified direction.
  iterator :: proc(t: ^$T/Tree($Value), direction: Direction) -> Iterator(Value)

  // `iterator_get` returns the node currently pointed to by the iterator, or nil if and only if (⟺) the node has been removed, the tree is empty, or the end of the tree has been reached.
  iterator_get :: proc(it: ^$I/Iterator($Value)) -> ^Node(Value)

  // `iterator_next` advances the iterator and returns the (node, true) or or (nil, false) if and only if (⟺) the end of the tree has been reached.
  iterator_next :: proc(it: ^$I/Iterator($Value)) -> (^Node(Value), bool)

  // `iterator_remove` removes the node currently pointed to by the iterator, and returns true if and only if (⟺) the removal was successful. Semantics are the same as the Tree remove.
  iterator_remove :: proc(it: ^$I/Iterator($Value), call_on_remove: bool = true) -> bool

  // `last` returns the last element in the tree (in-order) or nil if and only if (⟺) the tree is empty.
  last :: proc(t: ^$T/Tree($Value)) -> ^Node(Value)

  // `len` returns the number of elements in the tree.
  len :: proc(t: ^$T/Tree($Value)) -> int

  // `remove_node` removes a node from the tree, and returns true if and only if (⟺) the removal was successful. While the node's value will be left intact, the node itself will be freed via the tree's node allocator.
  remove_node :: proc(t: ^$T/Tree($Value), node: ^Node(Value), call_on_remove: bool = true) -> bool

  // `remove_value` removes a value from the tree, and returns true if and only if (⟺) the removal was successful. While the node's value will be left intact, the node itself will be freed via the tree's node allocator.
  remove_value :: proc(t: ^$T/Tree($Value), value: Value, call_on_remove: bool = true) -> bool
