import std/reservedmem

## :Authors: Zahary Karadjov
module reservedmem
  ## Return the Euclidean distance between the two points.
  template distance*(lhs, rhs: pointer): int
  ## Compute a pointer displaced by the requested byte offset within the reserved memory region.
  template shift*(p: pointer, distance: int): pointer
  ## Number of elements currently in use, independent of the amount of reserved storage.
  func len*(m: ReservedMem): int
  ## Number of elements covered by committed memory in the reserved region.
  func commitedLen*(m: ReservedMem): int
  ## Maximum number of elements that can fit in the reserved region.
  func maxLen*(m: ReservedMem): int
  ## Change the logical length within the reserved address space. Keep the new length within `maxLen`.
  proc setLen*(m: var ReservedMem, newLen: int)
  ## Number of elements currently in use, independent of the amount of reserved storage.
  func len*(s: ReservedMemSeq[T]): int
  ## Change the logical length within the reserved address space. Keep the new length within `maxLen`.
  proc setLen*(s: var ReservedMemSeq[T], newLen: int)
  ## Append a value after the last occupied position, growing the logical length.
  proc add*(s: var ReservedMemSeq[T], val: T)
  ## Remove and return the last element. Check for an empty collection before consuming the result.
  proc pop*(s: var ReservedMemSeq[T]): T
  ## Number of elements covered by committed memory in the reserved region.
  func commitedLen*(s: ReservedMemSeq[T]): int
  ## Maximum number of elements that can fit in the reserved region.
  func maxLen*(s: ReservedMemSeq[T]): int
