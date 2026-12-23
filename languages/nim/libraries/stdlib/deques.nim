import std/deques

## An implementation of a `deque`:idx: (double-ended queue). The underlying implementation uses a `seq`.
module deques

  ## Returns the number of elements of `deq`.
  func len*(deq: Deque): int

  ## Returns the lowest possible index of a deque
  func low*(deq: Deque): int

  ## Returns the highest possible index of a deque
  func high*(deq: Deque): int

  ## Initialize a deque with the given pre-allocated capacity.
  func initDeque*(initialSize: int = defaultInitialSize): Deque[T]

  ## Yields every element of `deq`.
  iterator items*(deq: Deque[T]): lent T

  ## Yields every element of `deq`, which can be modified.
  iterator mitems*(deq: var Deque[T]): var T

  ## Yields every `(position, value)`-pair of `deq`.
  iterator pairs*(deq: Deque[T]): tuple[key: int, val: T]

  ## Returns true if `item` is in `deq` or false if not found.
  func contains*(deq: Deque[T], item: T): bool

  ## Adds an `item` to the beginning of `deq`.
  proc addFirst*(deq: var Deque[T], item: sink T)

  ## Adds an `item` to the end of `deq`.
  proc addLast*(deq: var Deque[T], item: sink T)

  ## Creates a new deque that contains the elements of `x` (in the same order).
  func toDeque*(x: openArray[T]): Deque[T]

  ## Returns the first element of `deq`, but does not remove it from the deque.
  func peekFirst*(deq: Deque[T]): lent T

  ## Returns the last element of `deq`, but does not remove it from the deque.
  func peekLast*(deq: Deque[T]): lent T

  ## Returns a mutable reference to the first element of `deq`, but does not remove it from the deque.
  func peekFirst*(deq: var Deque[T]): var T

  ## Returns a mutable reference to the last element of `deq`, but does not remove it from the deque.
  func peekLast*(deq: var Deque[T]): var T

  ## Removes and returns the first element of the `deq`.
  proc popFirst*(deq: var Deque[T]): T

  ## Removes and returns the last element of the `deq`.
  proc popLast*(deq: var Deque[T]): T

  ## Resets the deque so that it is empty without releasing its buffer.
  proc clear*(deq: var Deque[T])

  ## Removes `fromFirst` elements from the front of the deque and `fromLast` elements from the back.
  proc shrink*(deq: var Deque[T], fromFirst = 0, fromLast = 0)

  ## Hashing of Deque.
  func hash*(deq: Deque[T]): Hash
