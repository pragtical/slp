import std/lists

## Implementation of: * `singly linked lists <#SinglyLinkedList>`_ * `doubly linked lists <#DoublyLinkedList>`_ * `singly linked rings <#SinglyLinkedRing>`_ (circular lists) * `doubly linked rings <#DoublyLinkedRing>`_ (circular lists)
module lists

  ## Creates a new singly linked list that is empty.
  proc initSinglyLinkedList*(): SinglyLinkedList[T]

  ## Creates a new doubly linked list that is empty.
  proc initDoublyLinkedList*(): DoublyLinkedList[T]

  ## Creates a new singly linked ring that is empty.
  proc initSinglyLinkedRing*(): SinglyLinkedRing[T]

  ## Creates a new doubly linked ring that is empty.
  proc initDoublyLinkedRing*(): DoublyLinkedRing[T]

  ## Creates a new doubly linked node with the given `value`.
  proc newDoublyLinkedNode*(value: T): DoublyLinkedNode[T]

  ## Creates a new singly linked node with the given `value`.
  proc newSinglyLinkedNode*(value: T): SinglyLinkedNode[T]

  ## Yields every value of `L`.
  iterator items*(L: SomeLinkedList[T]): T

  ## Yields every value of `L`.
  iterator items*(L: SomeLinkedRing[T]): T

  ## Yields every value of `L` so that you can modify it.
  iterator mitems*(L: var SomeLinkedList[T]): var T

  ## Yields every value of `L` so that you can modify it.
  iterator mitems*(L: var SomeLinkedRing[T]): var T

  ## Iterates over every node of `x`. Removing the current node from the list during traversal is supported.
  iterator nodes*(L: SomeLinkedList[T]): SomeLinkedNode[T]

  ## Iterates over every node of `x`. Removing the current node from the list during traversal is supported.
  iterator nodes*(L: SomeLinkedRing[T]): SomeLinkedNode[T]

  ## Searches in the list for a value. Returns `nil` if the value does not exist.
  proc find*(L: SomeLinkedCollection[T], value: T): SomeLinkedNode[T]

  ## Searches in the list for a value. Returns `false` if the value does not exist, `true` otherwise. This allows the usage of the `in` and `notin` operators.
  proc contains*(L: SomeLinkedCollection[T], value: T): bool

  ## Prepends a shallow copy of `b` to the beginning of `a`.
  proc prepend*(a: var T, b: T)

  ## Moves `b` before the head of `a`. Efficiency: O(1). Note that `b` becomes empty after the operation unless it has the same address as `a`. Self-prepending results in a cycle.
  proc prependMoved*(a, b: var T)

  ## Appends (adds to the end) a node `n` to `L`. Efficiency: O(1).
  proc add*(L: var SinglyLinkedList[T], n: SinglyLinkedNode[T])

  ## Appends (adds to the end) a value to `L`. Efficiency: O(1).
  proc add*(L: var SinglyLinkedList[T], value: T)

  ## Prepends (adds to the beginning) a node to `L`. Efficiency: O(1).
  proc prepend*(L: var SinglyLinkedList[T], value: T)

  ## Creates a shallow copy of `a`.
  func copy*(a: SinglyLinkedList[T]): SinglyLinkedList[T]

  ## Moves `b` to the end of `a`. Efficiency: O(1). Note that `b` becomes empty after the operation unless it has the same address as `a`. Self-adding results in a cycle.
  proc addMoved*(a, b: var SinglyLinkedList[T])

  ## Appends (adds to the end) a node `n` to `L`. Efficiency: O(1).
  proc add*(L: var DoublyLinkedList[T], n: DoublyLinkedNode[T])

  ## Appends (adds to the end) a value to `L`. Efficiency: O(1).
  proc add*(L: var DoublyLinkedList[T], value: T)

  ## Prepends (adds to the beginning) a node `n` to `L`. Efficiency: O(1).
  proc prepend*(L: var DoublyLinkedList[T], n: DoublyLinkedNode[T])

  ## Prepends (adds to the beginning) a value to `L`. Efficiency: O(1).
  proc prepend*(L: var DoublyLinkedList[T], value: T)

  ## Creates a shallow copy of `a`.
  func copy*(a: DoublyLinkedList[T]): DoublyLinkedList[T]

  ## Moves `b` to the end of `a`. Efficiency: O(1). Note that `b` becomes empty after the operation unless it has the same address as `a`. Self-adding results in a cycle.
  proc addMoved*(a, b: var DoublyLinkedList[T])

  ## Appends a shallow copy of `b` to the end of `a`.
  proc add*(a: var T, b: T)

  ## Removes a node `n` from `L`. Returns `true` if `n` was found in `L`. Efficiency: O(n); the list is traversed until `n` is found. Attempting to remove an element not contained in the list is a no-op. When the list is cyclic, the cycle is preserved after removal.
  proc remove*(L: var SinglyLinkedList[T], n: SinglyLinkedNode[T]): bool

  ## Removes a node `n` from `L`. Efficiency: O(1). This function assumes, for the sake of efficiency, that `n` is contained in `L`, otherwise the effects are undefined. When the list is cyclic, the cycle is preserved after removal.
  proc remove*(L: var DoublyLinkedList[T], n: DoublyLinkedNode[T])

  ## Appends (adds to the end) a node `n` to `L`. Efficiency: O(1).
  proc add*(L: var SinglyLinkedRing[T], n: SinglyLinkedNode[T])

  ## Appends (adds to the end) a value to `L`. Efficiency: O(1).
  proc add*(L: var SinglyLinkedRing[T], value: T)

  ## Prepends (adds to the beginning) a node `n` to `L`. Efficiency: O(1).
  proc prepend*(L: var SinglyLinkedRing[T], n: SinglyLinkedNode[T])

  ## Prepends (adds to the beginning) a value to `L`. Efficiency: O(1).
  proc prepend*(L: var SinglyLinkedRing[T], value: T)

  ## Appends (adds to the end) a node `n` to `L`. Efficiency: O(1).
  proc add*(L: var DoublyLinkedRing[T], n: DoublyLinkedNode[T])

  ## Appends (adds to the end) a value to `L`. Efficiency: O(1).
  proc add*(L: var DoublyLinkedRing[T], value: T)

  ## Prepends (adds to the beginning) a node `n` to `L`. Efficiency: O(1).
  proc prepend*(L: var DoublyLinkedRing[T], n: DoublyLinkedNode[T])

  ## Prepends (adds to the beginning) a value to `L`. Efficiency: O(1).
  proc prepend*(L: var DoublyLinkedRing[T], value: T)

  ## Removes `n` from `L`. Efficiency: O(1). This function assumes, for the sake of efficiency, that `n` is contained in `L`, otherwise the effects are undefined.
  proc remove*(L: var DoublyLinkedRing[T], n: DoublyLinkedNode[T])

  ## Alias for `a.addMoved(b)`.
  proc appendMoved*(a, b: var T)

  ## Creates a new `SinglyLinkedList` from the members of `elems`.
  func toSinglyLinkedList*(elems: openArray[T]): SinglyLinkedList[T]

  ## Creates a new `SinglyLinkedRing` from the members of `elems`.
  func toSinglyLinkedRing*(elems: openArray[T]): SinglyLinkedRing[T]

  ## Creates a new `DoublyLinkedList` from the members of `elems`.
  func toDoublyLinkedList*(elems: openArray[T]): DoublyLinkedList[T]

  ## Creates a new `DoublyLinkedRing` from the members of `elems`.
  func toDoublyLinkedRing*(elems: openArray[T]): DoublyLinkedRing[T]
