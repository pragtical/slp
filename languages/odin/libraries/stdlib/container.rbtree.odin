import "core:container/rbtree"

// Use `import "core:container/rbtree"` for rbtree support. The module provides `destroy`, `find`, `find_or_insert` and `find_value`.
package container_rbtree

  // `destroy` de-initializes a tree.
  destroy :: proc(t: ^$T/Tree($Key, $Value), call_on_remove: bool = true)

  // `find` finds the key in the tree, and returns the corresponding node, or nil if and only if (⟺) the value is not present.
  find :: proc(t: $T/Tree($Key, $Value), key: Key) -> (node: ^Node(Key, Value))

  // `find_or_insert` attempts to insert the key-value pair into the tree, and returns the node, a boolean indicating if a new node was inserted, and the node allocator error if relevant. If the key is already present, the existing node is returned un-altered.
  find_or_insert :: proc(t: ^$T/Tree($Key, $Value), key: Key, value: Value) -> (n: ^Node(Key, Value), inserted: bool, err: runtime.Allocator_Error)

  // `find_value` finds the key in the tree, and returns the corresponding value, or nil if and only if (⟺) the value is not present.
  find_value :: proc(t: $T/Tree($Key, $Value), key: Key) -> (value: Value, ok: bool)

  // `first` returns the first node in the tree (in-order) or nil if and only if (⟺) the tree is empty.
  first :: proc(t: ^$T/Tree($Key, $Value)) -> ^Node(Key, Value)

  // `init_cmp` initializes a tree.
  init_cmp :: proc(t: ^$T/Tree($Key, $Value), cmp_fn: proc(a, b: Key) -> Ordering, node_allocator := context.allocator)

  // `init_ordered` initializes a tree containing ordered keys, with a comparison function that results in an ascending order sort.
  init_ordered :: proc(t: ^$T/Tree($Key, $Value), node_allocator := context.allocator)

  // `iterator` returns a tree iterator in the specified direction.
  iterator :: proc(t: ^$T/Tree($Key, $Value), direction: Direction) -> Iterator(Key, Value)

  // `iterator_from_pos` returns a tree iterator in the specified direction, spanning the range [pos, last] (inclusive).
  iterator_from_pos :: proc(t: ^$T/Tree($Key, $Value), pos: ^Node(Key, Value), direction: Direction) -> Iterator(Key, Value)

  // `iterator_get` returns the node currently pointed to by the iterator, or nil if and only if (⟺) the node has been removed, the tree is empty, or the end of the tree has been reached.
  iterator_get :: proc(it: ^$I/Iterator($Key, $Value)) -> ^Node(Key, Value)

  // `iterator_next` advances the iterator and returns the (node, true) or or (nil, false) if and only if (⟺) the end of the tree has been reached.
  iterator_next :: proc(it: ^$I/Iterator($Key, $Value)) -> (^Node(Key, Value), bool)

  // `iterator_remove` removes the node currently pointed to by the iterator, and returns true if and only if (⟺) the removal was successful. Semantics are the same as the Tree remove.
  iterator_remove :: proc(it: ^$I/Iterator($Key, $Value), call_on_remove: bool = true) -> bool

  // `last` returns the last element in the tree (in-order) or nil if and only if (⟺) the tree is empty.
  last :: proc(t: ^$T/Tree($Key, $Value)) -> ^Node(Key, Value)
  // Return the current element count. Allocated capacity can be larger than the logical length.
  len :: proc(t: $T/Tree($Key, $Value)) -> (node_count: int)
  // Returns `n == nil ? .Black : n._color`.
  node_color :: proc(n: ^$N/Node($Key, $Value)) -> (c: Color)

  // `remove_value` removes a value from the tree, and returns true if and only if (⟺) the removal was successful. While the node's key + value will be left intact, the node itself will be freed via the tree's node allocator.
  remove_key :: proc(t: ^$T/Tree($Key, $Value), key: Key, call_on_remove := true) -> bool

  // `remove_node` removes a node from the tree, and returns true if and only if (⟺) the removal was successful. While the node's key + value will be left intact, the node itself will be freed via the tree's node allocator.
  remove_node :: proc(t: ^$T/Tree($Key, $Value), node: ^$N/Node(Key, Value), call_on_remove := true) -> (found: bool)

  // `upsert` attempts to insert the key-value pair into the tree, and returns the node, a boolean indicating if a new node was inserted, and the node allocator error if relevant. If the key is already present, the existing node's value is updated.
  upsert :: proc(t: ^$T/Tree($Key, $Value), key: Key, value: Value) -> (n: ^Node(Key, Value), inserted: bool, err: runtime.Allocator_Error)
