import std/critbits

## This module implements a `crit bit tree`:idx: which is an efficient container for a sorted set of strings, or for a sorted mapping of strings. Based on the [excellent paper by Adam Langley](https://www.imperialviolet.org/binary/critbit.pdf). (A crit bit tree is a form of `radix tree`:idx: or `patricia trie`:idx:.)
module critbits

  ## Returns the number of elements in `c` in O(1).
  func len*(c: CritBitTree[T]): int

  ## Returns true if `c` contains the given `key`.
  func contains*(c: CritBitTree[T], key: string): bool

  ## Alias for `contains <#contains,CritBitTree[T],string>`_.
  func hasKey*(c: CritBitTree[T], key: string): bool

  ## Removes `key` (and its associated value) from the set `c`. If the `key` does not exist, nothing happens.
  proc excl*(c: var CritBitTree[T], key: string)

  ## Returns true if `c` does not contain the given `key`. If the key does exist, `c.excl(key)` is performed.
  proc missingOrExcl*(c: var CritBitTree[T], key: string): bool

  ## Returns true if `c` contains the given `key`. If the key does not exist, `c[key] = val` is performed.
  proc containsOrIncl*(c: var CritBitTree[T], key: string, val: sink T): bool

  ## Returns true if `c` contains the given `key`. If the key does not exist, it is inserted into `c`.
  proc containsOrIncl*(c: var CritBitTree[void], key: string): bool

  ## Increments `c[key]` by `val`.
  proc inc*(c: var CritBitTree[int]; key: string, val: int = 1)

  ## Includes `key` in `c`.
  proc incl*(c: var CritBitTree[void], key: string)

  ## Inserts `key` with value `val` into `c`.
  proc incl*(c: var CritBitTree[T], key: string, val: sink T)

  ## Yields all keys in lexicographical order.
  iterator keys*(c: CritBitTree[T]): string

  ## Yields all values of `c` in the lexicographical order of the corresponding keys.
  iterator values*(c: CritBitTree[T]): lent T

  ## Yields all values of `c` in the lexicographical order of the corresponding keys. The values can be modified.
  iterator mvalues*(c: var CritBitTree[T]): var T

  ## Alias for `keys <#keys.i,CritBitTree[T]>`_.
  iterator items*(c: CritBitTree[T]): string

  ## Yields all `(key, value)`-pairs of `c` in the lexicographical order of the corresponding keys.
  iterator pairs*(c: CritBitTree[T]): tuple[key: string, val: T]

  ## Yields all `(key, value)`-pairs of `c` in the lexicographical order of the corresponding keys. The yielded values can be modified.
  iterator mpairs*(c: var CritBitTree[T]): tuple[key: string, val: var T]

  ## Yields all keys starting with `prefix`.
  iterator keysWithPrefix*(c: CritBitTree[T], prefix: string): string

  ## Yields all values of `c` starting with `prefix` of the corresponding keys.
  iterator valuesWithPrefix*(c: CritBitTree[T], prefix: string): lent T

  ## Yields all values of `c` starting with `prefix` of the corresponding keys. The values can be modified.
  iterator mvaluesWithPrefix*(c: var CritBitTree[T], prefix: string): var T

  ## Alias for `keysWithPrefix <#keysWithPrefix.i,CritBitTree[T],string>`_.
  iterator itemsWithPrefix*(c: CritBitTree[T], prefix: string): string

  ## Returns the length of the longest common prefix of all keys in `c`. If `c` is empty, returns 0.
  func commonPrefixLen*(c: CritBitTree[T]): int

  ## Creates a new `CritBitTree` that contains the given `pairs`.
  proc toCritBitTree*(pairs: sink openArray[(string, T)]): CritBitTree[T]

  ## Creates a new `CritBitTree` that contains the given `items`.
  proc toCritBitTree*(items: sink openArray[string]): CritBitTree[void]
