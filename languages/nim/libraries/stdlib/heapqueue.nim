import std/heapqueue

## The `heapqueue` module implements a `binary heap data structure<https://en.wikipedia.org/wiki/Binary_heap>`_ that can be used as a `priority queue<https://en.wikipedia.org/wiki/Priority_queue>`_. They are represented as arrays for which `a[k] <= a[2*k+1]` and `a[k] <= a[2*k+2]` for all indices `k` (counting elements from 0). The interesting property of a heap is that `a[0]` is always its smallest element.
module heapqueue

  ## Creates a new empty heap.
  proc initHeapQueue*(): HeapQueue[T]

  ## Returns the number of elements of `heap`.
  proc len*(heap: HeapQueue[T]): int

  ## Iterates over each item of `heap`.
  iterator items*(heap: HeapQueue[T]): lent T

  ## Pushes `item` onto `heap`, maintaining the heap invariant.
  proc push*(heap: var HeapQueue[T], item: sink T)

  ## Creates a new HeapQueue that contains the elements of `x`.
  proc toHeapQueue*(x: openArray[T]): HeapQueue[T]

  ## Pops and returns the smallest item from `heap`, maintaining the heap invariant.
  proc pop*(heap: var HeapQueue[T]): T

  ## Linear scan to find the index of the item `x` or -1 if not found.
  proc find*(heap: HeapQueue[T], x: T): int

  ## Returns true if `x` is in `heap` or false if not found. This is a shortcut for `find(heap, x) >= 0`.
  proc contains*(heap: HeapQueue[T], x: T): bool

  ## Removes the element at `index` from `heap`, maintaining the heap invariant.
  proc del*(heap: var HeapQueue[T], index: Natural)

  ## Pops and returns the current smallest value, and add the new item. This is more efficient than `pop()` followed by `push()`, and can be more appropriate when using a fixed-size heap. Note that the value returned may be larger than `item`! That constrains reasonable uses of this routine unless written as part of a conditional replacement.
  proc replace*(heap: var HeapQueue[T], item: sink T): T

  ## Fast version of a `push()` followed by a `pop()`.
  proc pushpop*(heap: var HeapQueue[T], item: sink T): T

  ## Removes all elements from `heap`, making it empty.
  proc clear*(heap: var HeapQueue[T])
