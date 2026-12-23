import std/algorithm

## This module implements some common generic algorithms on `openArray`s.
module algorithm

  ## Assigns `value` to all elements of the slice `a[first..last]`.
  proc fill*(a: var openArray[T], first, last: Natural, value: T)

  ## Assigns `value` to all elements of the container `a`.
  proc fill*(a: var openArray[T], value: T)

  ## Reverses the slice `a[first..last]`.
  proc reverse*(a: var openArray[T], first, last: Natural)

  ## Reverses the contents of the container `a`.
  proc reverse*(a: var openArray[T])

  ## Returns the elements of `a` in reverse order.
  proc reversed*(a: openArray[T]): seq[T]
  ## Returns the elements of `a` in reverse order.
  proc reversed*(a: openArray[T], first: Natural, last: int): seq[T]

  ## Binary search for `key` in `a`. Return the index of `key` or -1 if not found. Assumes that `a` is sorted.
  proc binarySearch*(a: openArray[T], key: T): int

  ## Returns the index of the first element in `a` that is not less than (i.e. greater or equal to) `key`, or last if no such element is found. In other words if you have a sorted sequence and you call `insert(thing, elm, lowerBound(thing, elm))` the sequence will still be sorted. Assumes that `a` is sorted.
  proc lowerBound*(a: openArray[T], key: T): int

  ## Returns the index of the first element in `a` that is greater than `key`, or last if no such element is found. In other words if you have a sorted sequence and you call `insert(thing, elm, upperBound(thing, elm))` the sequence will still be sorted. Assumes that `a` is sorted.
  proc upperBound*(a: openArray[T], key: T): int
  ## Default Nim sort (an implementation of merge sort). The sorting is guaranteed to be stable (that is, equal elements stay in the same order) and the worst case is guaranteed to be O(n log n). Sorts by `cmp` in the specified `order`.
  proc sort*(a: var openArray[T], order = SortOrder.Ascending)

  ## Shortcut version of `sorted` that uses `system.cmp[T]` as the comparison function.
  proc sorted*(a: openArray[T], order = SortOrder.Ascending): seq[T]

  ## Convenience template around the `sorted` proc to reduce typing.
  template sortedByIt*(seq1, op: untyped): untyped

  ## Shortcut version of `isSorted` that uses `system.cmp[T]` as the comparison function.
  proc isSorted*(a: openArray[T], order = SortOrder.Ascending): bool

  ## Shortcut version of `merge` that uses `system.cmp[T]` as the comparison function.
  proc merge*(result: var seq[T], x, y: openArray[T])

  ## Produces the Cartesian product of the array. Every element of the result is a combination of one element from each seq in `x`, with the ith element coming from `x[i]`.
  proc product*(x: openArray[seq[T]]): seq[seq[T]]

  ## Calculates the next lexicographic permutation, directly modifying `x`. The result is whether a permutation happened, otherwise we have reached the last-ordered permutation.
  proc nextPermutation*(x: var openArray[T]): bool

  ## Calculates the previous lexicographic permutation, directly modifying `x`. The result is whether a permutation happened, otherwise we have reached the first-ordered permutation.
  proc prevPermutation*(x: var openArray[T]): bool

  ## Same as `rotateLeft`, but with default arguments for slice, so that this procedure operates on the entire `arg`, and not just on a part of it.
  proc rotateLeft*(arg: var openArray[T]; dist: int): int

  ## Same as `rotateLeft`, just with the difference that it does not modify the argument. It creates a new `seq` instead.
  proc rotatedLeft*(arg: openArray[T]; dist: int): seq[T]
