import std/packedsets

## The `packedsets` module implements an efficient `Ordinal` set implemented as a `sparse bit set`:idx:.
module packedsets

  ## Iterates over any included element of `s`.
  iterator items*(s: PackedSet[A]): A

  ## Returns true if `key` is in `s`.
  proc contains*(s: PackedSet[A], key: A): bool

  ## Includes an element `key` in `s`.
  proc incl*(s: var PackedSet[A], key: A)

  ## Includes all elements from `other` into `s`.
  proc incl*(s: var PackedSet[A], other: PackedSet[A])

  ## Creates a new `PackedSet[A]` that contains the elements of `x`.
  proc toPackedSet*(x: openArray[A]): PackedSet[A]

  ## Includes `key` in the set `s` and tells if `key` was already in `s`.
  proc containsOrIncl*(s: var PackedSet[A], key: A): bool

  ## Excludes `key` from the set `s`.
  proc excl*(s: var PackedSet[A], key: A)

  ## Excludes all elements from `other` from `s`.
  proc excl*(s: var PackedSet[A], other: PackedSet[A])

  ## Returns the number of elements in `s`.
  proc len*(s: PackedSet[A]): int

  ## Excludes `key` from the set `s` and tells if `key` was already missing from `s`.
  proc missingOrExcl*(s: var PackedSet[A], key: A): bool

  ## Clears the `PackedSet[A]` back to an empty state.
  proc clear*(result: var PackedSet[A])

  ## Returns true if `x` is empty, false otherwise.
  proc isNil*(x: PackedSet[A]): bool

  ## Copies `src` to `dest`. `dest` does not need to be initialized by the `initPackedSet proc <#initPackedSet>`_.
  proc assign*(dest: var PackedSet[A], src: PackedSet[A])

  ## Returns the union of the sets `s1` and `s2`.
  proc union*(s1, s2: PackedSet[A]): PackedSet[A]

  ## Returns the intersection of the sets `s1` and `s2`.
  proc intersection*(s1, s2: PackedSet[A]): PackedSet[A]

  ## Returns the difference of the sets `s1` and `s2`.
  proc difference*(s1, s2: PackedSet[A]): PackedSet[A]

  ## Returns the symmetric difference of the sets `s1` and `s2`.
  proc symmetricDifference*(s1, s2: PackedSet[A]): PackedSet[A]

  ## Returns true if the sets `s1` and `s2` have no items in common.
  proc disjoint*(s1, s2: PackedSet[A]): bool

  ## Alias for `len() <#len,PackedSet[A]>`_.
  proc card*(s: PackedSet[A]): int
