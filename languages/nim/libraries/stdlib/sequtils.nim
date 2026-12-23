import std/sequtils

## Although this module has `seq` in its name, it implements operations not only for the `seq`:idx: type, but for three built-in container types under the `openArray` umbrella: * sequences * strings * array
module sequtils

  ## Takes several sequences' items and returns them inside a new sequence. All sequences must be of the same type.
  func concat*(seqs: varargs[seq[T]]): seq[T]

  ## Adds `x` to the container `s` if it is not already present. Uses `==` to check if the item is already present.
  func addUnique*(s: var seq[T], x: sink T)

  ## Returns the number of occurrences of the item `x` in the container `s`.
  func count*(s: openArray[T], x: T): int

  ## Returns a new sequence with the items of the container `s` repeated `n` times. `n` must be a non-negative number (zero or more).
  func cycle*(s: openArray[T], n: Natural): seq[T]

  ## Returns a new sequence with the item `x` repeated `n` times. `n` must be a non-negative number (zero or more).
  proc repeat*(x: T, n: Natural): seq[T]

  ## Returns a new sequence without duplicates.
  func deduplicate*(s: openArray[T], isSorted: bool = false): seq[T]

  ## The minimum value of `x`.
  proc min*(x: openArray[T], cmp: proc(a, b: T): int): T

  ## The maximum value of `x`.
  proc max*(x: openArray[T], cmp: proc(a, b: T): int): T

  ## Returns the index of the minimum value of `s`. `T` needs to have a `<` operator.
  func minIndex*(s: openArray[T]): int

  ## Returns the index of the minimum value of `s`.
  func minIndex*(s: openArray[T], cmp: proc(a, b: T): int): int

  ## Returns the index of the maximum value of `s`. `T` needs to have a `<` operator.
  func maxIndex*(s: openArray[T]): int

  ## Returns the index of the maximum value of `s`.
  func maxIndex*(s: openArray[T], cmp: proc(a, b: T): int): int

  ## The minimum and maximum values of `x`. `T` needs to have a `<` operator.
  func minmax*(x: openArray[T]): (T, T)

  ## The minimum and maximum values of `x`.
  func minmax*(x: openArray[T], cmp: proc(a, b: T): int): (T, T)

  ## Iterates through a container and returns the index of the first item that fulfills the predicate, or -1
  template findIt*(s, predicate: untyped): int

  ## Returns a tuple of two sequences split out from a sequence of 2-field tuples.
  proc unzip*(s: openArray[(S, T)]): (seq[S], seq[T])

  ## Splits and distributes a sequence `s` into `num` sub-sequences.
  func distribute*(s: seq[T], num: Positive, spread = true): seq[seq[T]]
  ## Returns a new sequence with the results of the `op` proc applied to every item in the container `s`.
  proc map*(s: openArray[T], op: proc (x: T): S {.closure.})
  ## Same as `apply` but for a proc that does not return anything and does not mutate `s` directly.
  proc apply*(s: var openArray[T], op: proc (x: var T) {.closure.})
  ## Same as `apply` but for a proc that does not return anything and does not mutate `s` directly.
  proc apply*(s: var openArray[T], op: proc (x: T): T {.closure.})

  ## Same as `apply` but for a proc that does not return anything and does not mutate `s` directly.
  proc apply*(s: openArray[T], op: proc (x: T) {.closure.})

  ## Iterates through a container `s` and yields every item that fulfills the predicate `pred` (a function that returns a `bool`).
  iterator filter*(s: openArray[T], pred: proc(x: T): bool {.closure.}): T
  ## Iterates through a container `s` and yields every item that fulfills the predicate `pred` (a function that returns a `bool`).
  proc filter*(s: openArray[T], pred: proc(x: T): bool {.closure.}): seq[T]
  ## Keeps the items in the passed sequence `s` if they fulfill the predicate `pred` (a function that returns a `bool`).
  proc keepIf*(s: var seq[T], pred: proc(x: T): bool {.closure.})

  ## Deletes the items `s[slice]`, raising `IndexDefect` if the slice contains elements out of range.
  func delete*(s: var seq[T]; slice: Slice[int])

  ## Deletes the items of a sequence `s` at positions `first..last` (including both ends of the range). This modifies `s` itself, it does not return a copy.
  func delete*(s: var seq[T]; first, last: Natural)

  ## Inserts items from `src` into `dest` at position `pos`. This modifies `dest` itself, it does not return a copy.
  func insert*(dest: var seq[T], src: openArray[T], pos = 0)

  ## Returns a new sequence with all the items of `s` that fulfill the predicate `pred`.
  template filterIt*(s, pred: untyped): untyped

  ## Keeps the items in the passed sequence (must be declared as a `var`) if they fulfill the predicate.
  template keepItIf*(varSeq: seq, pred: untyped)

  ## Iterates through a container and checks if every item fulfills the predicate.
  proc all*(s: openArray[T], pred: proc(x: T): bool {.closure.}): bool

  ## Iterates through a container and checks if every item fulfills the predicate.
  template allIt*(s, pred: untyped): bool

  ## Iterates through a container and checks if at least one item fulfills the predicate.
  proc any*(s: openArray[T], pred: proc(x: T): bool {.closure.}): bool

  ## Iterates through a container and checks if at least one item fulfills the predicate.
  template anyIt*(s, pred: untyped): bool

  ## Transforms any iterable (anything that can be iterated over, e.g. with a for-loop) into a sequence.
  template toSeq*(iter: untyped): untyped

  ## Template to fold a sequence from left to right, returning the accumulation.
  template foldl*(sequence, operation: untyped): untyped

  ## Template to fold a sequence from left to right, returning the accumulation.
  template foldl*(sequence, operation, first): untyped

  ## Template to fold a sequence from right to left, returning the accumulation.
  template foldr*(sequence, operation: untyped): untyped

  ## Returns a new sequence with the results of the `op` proc applied to every item in the container `s`.
  template mapIt*(s: typed, op: untyped): untyped

  ## Convenience template around the mutable `apply` proc to reduce typing.
  template applyIt*(varSeq, op: untyped)

  ## Creates a new `seq` of length `len`, calling `init` to initialize each value of the seq.
  template newSeqWith*(len: int, init: untyped): untyped

  ## Iterates over each element yielded by a closure iterator. This may not seem particularly useful on its own, but this allows closure iterators to be used by the mapIt, filterIt, allIt, anyIt, etc. templates.
  iterator items*(xs: iterator: T): T
