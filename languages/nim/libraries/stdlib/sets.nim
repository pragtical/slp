import std/sets

## The `sets` module implements an efficient `hash set`:idx: and ordered hash set.
module sets

  ## Initializes a hash set.
  proc init*(s: var HashSet[A], initialSize = defaultInitialSize)

  ## Wrapper around `init proc <#init,HashSet[A]>`_ for initialization of hash sets.
  proc initHashSet*(initialSize = defaultInitialSize): HashSet[A]

  ## Returns true if `key` is in `s`.
  proc contains*(s: HashSet[A], key: A): bool

  ## Returns the number of elements in `s`.
  proc len*(s: HashSet[A]): int

  ## Alias for `len() <#len,HashSet[A]>`_.
  proc card*(s: HashSet[A]): int

  ## Includes an element `key` in `s`.
  proc incl*(s: var HashSet[A], key: A)

  ## Includes all elements from `other` set into `s` (must be declared as `var`).
  proc incl*(s: var HashSet[A], other: HashSet[A])

  ## Creates a new hash set that contains the members of the given collection (seq, array, or string) `keys`.
  proc toHashSet*(keys: openArray[A]): HashSet[A]

  ## Iterates over elements of the set `s`.
  iterator items*(s: HashSet[A]): lent A

  ## Includes `key` in the set `s` and tells if `key` was already in `s`.
  proc containsOrIncl*(s: var HashSet[A], key: A): bool

  ## Excludes `key` from the set `s`.
  proc excl*(s: var HashSet[A], key: A)

  ## Excludes all elements of `other` set from `s`.
  proc excl*(s: var HashSet[A], other: HashSet[A])

  ## Excludes `key` in the set `s` and tells if `key` was already missing from `s`.
  proc missingOrExcl*(s: var HashSet[A], key: A): bool

  ## Removes and returns an arbitrary element from the set `s`.
  proc pop*(s: var HashSet[A]): A

  ## Clears the HashSet back to an empty state, without shrinking any of the existing storage.
  proc clear*(s: var HashSet[A])

  ## Returns the union of the sets `s1` and `s2`.
  proc union*(s1, s2: HashSet[A]): HashSet[A]

  ## Returns the intersection of the sets `s1` and `s2`.
  proc intersection*(s1, s2: HashSet[A]): HashSet[A]

  ## Returns the difference of the sets `s1` and `s2`.
  proc difference*(s1, s2: HashSet[A]): HashSet[A]

  ## Returns the symmetric difference of the sets `s1` and `s2`.
  proc symmetricDifference*(s1, s2: HashSet[A]): HashSet[A]

  ## Returns `true` if the sets `s1` and `s2` have no items in common.
  proc disjoint*(s1, s2: HashSet[A]): bool

  ## Returns a new set after applying `op` proc on each of the elements of `data` set.
  proc map*(data: HashSet[A], op: proc (x: A): B {.closure.}): HashSet[B]

  ## Hashing of HashSet.
  proc hash*(s: HashSet[A]): Hash
  ## Create an empty set ready for insertion and membership tests.
  proc initSet*(initialSize = defaultInitialSize): HashSet[A]
  ## Collect the input values into a set, removing duplicates.
  proc toSet*(keys: openArray[A]): HashSet[A]
  ## Returns `true` if the set has been initialized (with `initHashSet proc <#initHashSet>`_ or `init proc <#init,HashSet[A]>`_).
  proc isValid*(s: HashSet[A]): bool

  ## Initializes an ordered hash set.
  proc init*(s: var OrderedSet[A], initialSize = defaultInitialSize)

  ## Wrapper around `init proc <#init,OrderedSet[A]>`_ for initialization of ordered hash sets.
  proc initOrderedSet*(initialSize = defaultInitialSize): OrderedSet[A]

  ## Creates a new hash set that contains the members of the given collection (seq, array, or string) `keys`.
  proc toOrderedSet*(keys: openArray[A]): OrderedSet[A]

  ## Returns true if `key` is in `s`.
  proc contains*(s: OrderedSet[A], key: A): bool

  ## Includes an element `key` in `s`.
  proc incl*(s: var OrderedSet[A], key: A)

  ## Includes all elements from the OrderedSet `other` into HashSet `s` (must be declared as `var`).
  proc incl*(s: var HashSet[A], other: OrderedSet[A])

  ## Includes `key` in the set `s` and tells if `key` was already in `s`.
  proc containsOrIncl*(s: var OrderedSet[A], key: A): bool

  ## Excludes `key` from the set `s`. Efficiency: `O(n)`.
  proc excl*(s: var OrderedSet[A], key: A)

  ## Excludes `key` in the set `s` and tells if `key` was already missing from `s`. Efficiency: O(n).
  proc missingOrExcl*(s: var OrderedSet[A], key: A): bool

  ## Clears the OrderedSet back to an empty state, without shrinking any of the existing storage.
  proc clear*(s: var OrderedSet[A])

  ## Returns the number of elements in `s`.
  proc len*(s: OrderedSet[A]): int

  ## Alias for `len() <#len,OrderedSet[A]>`_.
  proc card*(s: OrderedSet[A]): int

  ## Hashing of OrderedSet.
  proc hash*(s: OrderedSet[A]): Hash

  ## Iterates over keys in the ordered set `s` in insertion order.
  iterator items*(s: OrderedSet[A]): lent A

  ## Iterates through (position, value) tuples of OrderedSet `s`.
  iterator pairs*(s: OrderedSet[A]): tuple[a: int, b: A]
