import "core:slice/heap"

// Use `import "core:slice/heap"` for heap support. The module provides `is_heap_until`, `make`, `pop` and `push`.
package heap

  // Examines the slice and finds the largest range which is a max-heap. Elements are compared with user-supplied comparison procedure.
  is_heap_until :: proc(data: []$T, less: proc(a, b: T) -> bool) -> int

  // Constructs a max heap in slice given by data with comparator. A max heap is a range of elements which has the following properties:
  make :: proc(data: []$T, less: proc(a, b: T) -> bool)

  // Swaps the value in position data[0] and the value in data[len(data)-1] and makes subrange [0, len(data)-1) into a heap. This has the effect of removing the first element from the heap.
  pop :: proc(data: []$T, less: proc(a, b: T) -> bool)

  // Inserts the element at the position len(data)-1 into the max heap with comparator.
  push :: proc(data: []$T, less: proc(a, b: T) -> bool)

  // Converts the max heap into a sorted range in ascending order. The resulting slice will no longer be a heap after this.
  sort :: proc(data: []$T, less: proc(a, b: T) -> bool)
