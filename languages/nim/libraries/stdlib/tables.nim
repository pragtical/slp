import std/tables

## The `tables` module implements variants of an efficient `hash table`:idx: (also often named `dictionary`:idx: in other programming languages) that is a mapping from keys to values.
module tables

  ## Creates a new hash table that is empty.
  proc initTable*(initialSize = defaultInitialSize): Table[A, B]

  ## Creates a new hash table that contains the given `pairs`.
  proc toTable*(pairs: openArray[(A, B)]): Table[A, B]

  ## Returns true if `key` is in the table `t`.
  proc hasKey*(t: Table[A, B], key: A): bool

  ## Alias of `hasKey proc<#hasKey,Table[A,B],A>`_ for use with the `in` operator.
  proc contains*(t: Table[A, B], key: A): bool

  ## Returns true if `key` is in the table, otherwise inserts `value`.
  proc hasKeyOrPut*(t: var Table[A, B], key: A, val: B): bool

  ## Retrieves the value at `t[key]` if `key` is in `t`. Otherwise, the default initialization value for type `B` is returned (e.g. 0 for any integer type).
  proc getOrDefault*(t: Table[A, B], key: A): B

  ## Retrieves the value at `t[key]` if `key` is in `t`. Otherwise, `def` is returned.
  proc getOrDefault*(t: Table[A, B], key: A, def: B): B

  ## Retrieves value at `t[key]` or puts `val` if not present, either way returning a value which can be modified.
  proc mgetOrPut*(t: var Table[A, B], key: A, val: B): var B

  ## Retrieves the value at `t[key]` or puts the default initialization value for type `B` (e.g. 0 for any integer type).
  proc mgetOrPut*(t: var Table[A, B], key: A): var B

  ## Returns the number of keys in `t`.
  proc len*(t: Table[A, B]): int
  ## Puts a new `(key, value)` pair into `t` even if `t[key]` already exists.
  proc add*(t: var Table[A, B], key: A, val: sink B)

  ## Deletes `key` from hash table `t`. Does nothing if the key does not exist.
  proc del*(t: var Table[A, B], key: A)

  ## Deletes the `key` from the table. Returns `true`, if the `key` existed, and sets `val` to the mapping of the key. Otherwise, returns `false`, and the `val` is unchanged.
  proc pop*(t: var Table[A, B], key: A, val: var B): bool

  ## Alias for: * `pop proc<#pop,Table[A,B],A,B>`_
  proc take*(t: var Table[A, B], key: A, val: var B): bool

  ## Resets the table so that it is empty.
  proc clear*(t: var Table[A, B])

  ## Index the collection with the proc provided.
  proc indexBy*(collection: A, index: proc(x: B): C): Table[C, B]

  ## Retrieves the value at `t[key]`.
  template withValue*(t: var Table[A, B], key: A, value, body: untyped)

  ## Iterates over any `(key, value)` pair in the table `t`.
  iterator pairs*(t: Table[A, B]): (A, B)

  ## Iterates over any `(key, value)` pair in the table `t` (must be declared as `var`). The values can be modified.
  iterator mpairs*(t: var Table[A, B]): (A, var B)

  ## Iterates over any key in the table `t`.
  iterator keys*(t: Table[A, B]): lent A

  ## Iterates over any value in the table `t`.
  iterator values*(t: Table[A, B]): lent B

  ## Iterates over any value in the table `t` (must be declared as `var`). The values can be modified.
  iterator mvalues*(t: var Table[A, B]): var B
  ## Iterates over any value in the table `t` that belongs to the given `key`. `sorted(toSeq(a.allValues('z'))) == @[10, 20, 30]`.
  iterator allValues*(t: Table[A, B]; key: A): B

  ## Creates a new ref hash table that is empty.
  proc newTable*(initialSize = defaultInitialSize): TableRef[A, B]

  ## Creates a new ref hash table that contains the given `pairs`.
  proc newTable*(pairs: openArray[(A, B)]): TableRef[A, B]

  ## Index the collection with the proc provided.
  proc newTableFrom*(collection: A, index: proc(x: B): C): TableRef[C, B]

  ## Returns true if `key` is in the table `t`.
  proc hasKey*(t: TableRef[A, B], key: A): bool

  ## Alias of `hasKey proc<#hasKey,TableRef[A,B],A>`_ for use with the `in` operator.
  proc contains*(t: TableRef[A, B], key: A): bool

  ## Returns true if `key` is in the table, otherwise inserts `value`.
  proc hasKeyOrPut*(t: TableRef[A, B], key: A, val: B): bool

  ## Retrieves the value at `t[key]` if `key` is in `t`. Otherwise, the default initialization value for type `B` is returned (e.g. 0 for any integer type).
  proc getOrDefault*(t: TableRef[A, B], key: A): B

  ## Retrieves the value at `t[key]` if `key` is in `t`. Otherwise, `def` is returned.
  proc getOrDefault*(t: TableRef[A, B], key: A, def: B): B

  ## Retrieves value at `t[key]` or puts `val` if not present, either way returning a value which can be modified.
  proc mgetOrPut*(t: TableRef[A, B], key: A, val: B): var B

  ## Retrieves the value at `t[key]` or puts the default initialization value for type `B` (e.g. 0 for any integer type).
  proc mgetOrPut*(t: TableRef[A, B], key: A): var B

  ## Returns the number of keys in `t`.
  proc len*(t: TableRef[A, B]): int
  ## Puts a new `(key, value)` pair into `t` even if `t[key]` already exists.
  proc add*(t: TableRef[A, B], key: A, val: sink B)

  ## Deletes `key` from hash table `t`. Does nothing if the key does not exist.
  proc del*(t: TableRef[A, B], key: A)

  ## Deletes the `key` from the table. Returns `true`, if the `key` existed, and sets `val` to the mapping of the key. Otherwise, returns `false`, and the `val` is unchanged.
  proc pop*(t: TableRef[A, B], key: A, val: var B): bool

  ## Alias for: * `pop proc<#pop,TableRef[A,B],A,B>`_
  proc take*(t: TableRef[A, B], key: A, val: var B): bool

  ## Resets the table so that it is empty.
  proc clear*(t: TableRef[A, B])

  ## Iterates over any `(key, value)` pair in the table `t`.
  iterator pairs*(t: TableRef[A, B]): (A, B)

  ## Iterates over any `(key, value)` pair in the table `t`. The values can be modified.
  iterator mpairs*(t: TableRef[A, B]): (A, var B)

  ## Iterates over any key in the table `t`.
  iterator keys*(t: TableRef[A, B]): lent A

  ## Iterates over any value in the table `t`.
  iterator values*(t: TableRef[A, B]): lent B

  ## Iterates over any value in the table `t`. The values can be modified.
  iterator mvalues*(t: TableRef[A, B]): var B

  ## Creates a new ordered hash table that is empty.
  proc initOrderedTable*(initialSize = defaultInitialSize): OrderedTable[A, B]

  ## Creates a new ordered hash table that contains the given `pairs`.
  proc toOrderedTable*(pairs: openArray[(A, B)]): OrderedTable[A, B]

  ## Returns true if `key` is in the table `t`.
  proc hasKey*(t: OrderedTable[A, B], key: A): bool

  ## Alias of `hasKey proc<#hasKey,OrderedTable[A,B],A>`_ for use with the `in` operator.
  proc contains*(t: OrderedTable[A, B], key: A): bool

  ## Returns true if `key` is in the table, otherwise inserts `value`.
  proc hasKeyOrPut*(t: var OrderedTable[A, B], key: A, val: B): bool

  ## Retrieves the value at `t[key]` if `key` is in `t`. Otherwise, the default initialization value for type `B` is returned (e.g. 0 for any integer type).
  proc getOrDefault*(t: OrderedTable[A, B], key: A): B

  ## Retrieves the value at `t[key]` if `key` is in `t`. Otherwise, `def` is returned.
  proc getOrDefault*(t: OrderedTable[A, B], key: A, def: B): B

  ## Retrieves value at `t[key]` or puts `val` if not present, either way returning a value which can be modified.
  proc mgetOrPut*(t: var OrderedTable[A, B], key: A, val: B): var B

  ## Retrieves the value at `t[key]` or puts the default initialization value for type `B` (e.g. 0 for any integer type).
  proc mgetOrPut*(t: var OrderedTable[A, B], key: A): var B

  ## Returns the number of keys in `t`.
  proc len*(t: OrderedTable[A, B]): int
  ## Puts a new `(key, value)` pair into `t` even if `t[key]` already exists.
  proc add*(t: var OrderedTable[A, B], key: A, val: sink B)

  ## Deletes `key` from hash table `t`. Does nothing if the key does not exist.
  proc del*(t: var OrderedTable[A, B], key: A)

  ## Deletes the `key` from the table. Returns `true`, if the `key` existed, and sets `val` to the mapping of the key. Otherwise, returns `false`, and the `val` is unchanged.
  proc pop*(t: var OrderedTable[A, B], key: A, val: var B): bool

  ## Resets the table so that it is empty.
  proc clear*(t: var OrderedTable[A, B])

  ## Iterates over any `(key, value)` pair in the table `t` in insertion order.
  iterator pairs*(t: OrderedTable[A, B]): (A, B)

  ## Iterates over any `(key, value)` pair in the table `t` (must be declared as `var`) in insertion order. The values can be modified.
  iterator mpairs*(t: var OrderedTable[A, B]): (A, var B)

  ## Iterates over any key in the table `t` in insertion order.
  iterator keys*(t: OrderedTable[A, B]): lent A

  ## Iterates over any value in the table `t` in insertion order.
  iterator values*(t: OrderedTable[A, B]): lent B

  ## Iterates over any value in the table `t` (must be declared as `var`) in insertion order. The values can be modified.
  iterator mvalues*(t: var OrderedTable[A, B]): var B

  ## Creates a new ordered ref hash table that is empty.
  proc newOrderedTable*(initialSize = defaultInitialSize): OrderedTableRef[A, B]

  ## Creates a new ordered ref hash table that contains the given `pairs`.
  proc newOrderedTable*(pairs: openArray[(A, B)]): OrderedTableRef[A, B]

  ## Returns true if `key` is in the table `t`.
  proc hasKey*(t: OrderedTableRef[A, B], key: A): bool

  ## Alias of `hasKey proc<#hasKey,OrderedTableRef[A,B],A>`_ for use with the `in` operator.
  proc contains*(t: OrderedTableRef[A, B], key: A): bool

  ## Returns true if `key` is in the table, otherwise inserts `value`.
  proc hasKeyOrPut*(t: OrderedTableRef[A, B], key: A, val: B): bool

  ## Retrieves the value at `t[key]` if `key` is in `t`. Otherwise, the default initialization value for type `B` is returned (e.g. 0 for any integer type).
  proc getOrDefault*(t: OrderedTableRef[A, B], key: A): B

  ## Retrieves the value at `t[key]` if `key` is in `t`. Otherwise, `def` is returned.
  proc getOrDefault*(t: OrderedTableRef[A, B], key: A, def: B): B

  ## Retrieves value at `t[key]` or puts `val` if not present, either way returning a value which can be modified.
  proc mgetOrPut*(t: OrderedTableRef[A, B], key: A, val: B): var B

  ## Retrieves the value at `t[key]` or puts the default initialization value for type `B` (e.g. 0 for any integer type).
  proc mgetOrPut*(t: OrderedTableRef[A, B], key: A): var B

  ## Returns the number of keys in `t`.
  proc len*(t: OrderedTableRef[A, B]): int
  ## Puts a new `(key, value)` pair into `t` even if `t[key]` already exists.
  proc add*(t: OrderedTableRef[A, B], key: A, val: sink B)

  ## Deletes `key` from hash table `t`. Does nothing if the key does not exist.
  proc del*(t: OrderedTableRef[A, B], key: A)

  ## Deletes the `key` from the table. Returns `true`, if the `key` existed, and sets `val` to the mapping of the key. Otherwise, returns `false`, and the `val` is unchanged.
  proc pop*(t: OrderedTableRef[A, B], key: A, val: var B): bool

  ## Resets the table so that it is empty.
  proc clear*(t: OrderedTableRef[A, B])

  ## Iterates over any `(key, value)` pair in the table `t` in insertion order.
  iterator pairs*(t: OrderedTableRef[A, B]): (A, B)

  ## Iterates over any `(key, value)` pair in the table `t` in insertion order. The values can be modified.
  iterator mpairs*(t: OrderedTableRef[A, B]): (A, var B)

  ## Iterates over any key in the table `t` in insertion order.
  iterator keys*(t: OrderedTableRef[A, B]): lent A

  ## Iterates over any value in the table `t` in insertion order.
  iterator values*(t: OrderedTableRef[A, B]): lent B

  ## Iterates over any value in the table `t` in insertion order. The values can be modified.
  iterator mvalues*(t: OrderedTableRef[A, B]): var B
  ## Increments `t[key]` by `val` (default: 1).
  proc inc*(t: var CountTable[A], key: A, val = 1)

  ## Creates a new count table that is empty.
  proc initCountTable*(initialSize = defaultInitialSize): CountTable[A]

  ## Creates a new count table with every member of a container `keys` having a count of how many times it occurs in that container.
  proc toCountTable*(keys: openArray[A]): CountTable[A]

  ## Increments `t[key]` by `val` (default: 1).
  proc inc*(t: var CountTable[A], key: A, val = 1)

  ## Returns the number of keys in `t`.
  proc len*(t: CountTable[A]): int

  ## Returns the `(key, value)` pair with the smallest `val`. Efficiency: O(n)
  proc smallest*(t: CountTable[A]): tuple[key: A, val: int]

  ## Returns the `(key, value)` pair with the largest `val`. Efficiency: O(n)
  proc largest*(t: CountTable[A]): tuple[key: A, val: int]

  ## Returns true if `key` is in the table `t`.
  proc hasKey*(t: CountTable[A], key: A): bool

  ## Alias of `hasKey proc<#hasKey,CountTable[A],A>`_ for use with the `in` operator.
  proc contains*(t: CountTable[A], key: A): bool

  ## Retrieves the value at `t[key]` if `key` is in `t`. Otherwise, the integer value of `def` is returned.
  proc getOrDefault*(t: CountTable[A], key: A; def: int = 0): int

  ## Deletes `key` from table `t`. Does nothing if the key does not exist.
  proc del*(t: var CountTable[A], key: A)

  ## Deletes the `key` from the table. Returns `true`, if the `key` existed, and sets `val` to the mapping of the key. Otherwise, returns `false`, and the `val` is unchanged.
  proc pop*(t: var CountTable[A], key: A, val: var int): bool

  ## Resets the table so that it is empty.
  proc clear*(t: var CountTable[A])

  ## Sorts the count table so that, by default, the entry with the highest counter comes first.
  proc sort*(t: var CountTable[A], order = SortOrder.Descending)

  ## Merges the second table into the first one (must be declared as `var`).
  proc merge*(s: var CountTable[A], t: CountTable[A])

  ## Iterates over any `(key, value)` pair in the table `t`.
  iterator pairs*(t: CountTable[A]): (A, int)

  ## Iterates over any `(key, value)` pair in the table `t` (must be declared as `var`). The values can be modified.
  iterator mpairs*(t: var CountTable[A]): (A, var int)

  ## Iterates over any key in the table `t`.
  iterator keys*(t: CountTable[A]): lent A

  ## Iterates over any value in the table `t`.
  iterator values*(t: CountTable[A]): int

  ## Iterates over any value in the table `t` (must be declared as `var`). The values can be modified.
  iterator mvalues*(t: var CountTable[A]): var int
  ## Increments `t[key]` by `val` (default: 1).
  proc inc*(t: CountTableRef[A], key: A, val = 1)

  ## Creates a new ref count table that is empty.
  proc newCountTable*(initialSize = defaultInitialSize): CountTableRef[A]

  ## Creates a new ref count table with every member of a container `keys` having a count of how many times it occurs in that container.
  proc newCountTable*(keys: openArray[A]): CountTableRef[A]

  ## Increments `t[key]` by `val` (default: 1).
  proc inc*(t: CountTableRef[A], key: A, val = 1)

  ## Returns the `(key, value)` pair with the smallest `val`. Efficiency: O(n)
  proc smallest*(t: CountTableRef[A]): tuple[key: A, val: int]

  ## Returns the `(key, value)` pair with the largest `val`. Efficiency: O(n)
  proc largest*(t: CountTableRef[A]): tuple[key: A, val: int]

  ## Returns true if `key` is in the table `t`.
  proc hasKey*(t: CountTableRef[A], key: A): bool

  ## Alias of `hasKey proc<#hasKey,CountTableRef[A],A>`_ for use with the `in` operator.
  proc contains*(t: CountTableRef[A], key: A): bool

  ## Retrieves the value at `t[key]` if `key` is in `t`. Otherwise, the integer value of `def` is returned.
  proc getOrDefault*(t: CountTableRef[A], key: A, def: int): int

  ## Returns the number of keys in `t`.
  proc len*(t: CountTableRef[A]): int

  ## Deletes `key` from table `t`. Does nothing if the key does not exist.
  proc del*(t: CountTableRef[A], key: A)

  ## Deletes the `key` from the table. Returns `true`, if the `key` existed, and sets `val` to the mapping of the key. Otherwise, returns `false`, and the `val` is unchanged.
  proc pop*(t: CountTableRef[A], key: A, val: var int): bool

  ## Resets the table so that it is empty.
  proc clear*(t: CountTableRef[A])

  ## Sorts the count table so that, by default, the entry with the highest counter comes first.
  proc sort*(t: CountTableRef[A], order = SortOrder.Descending)

  ## Merges the second table into the first one.
  proc merge*(s, t: CountTableRef[A])

  ## Iterates over any `(key, value)` pair in the table `t`.
  iterator pairs*(t: CountTableRef[A]): (A, int)

  ## Iterates over any `(key, value)` pair in the table `t`. The values can be modified.
  iterator mpairs*(t: CountTableRef[A]): (A, var int)

  ## Iterates over any key in the table `t`.
  iterator keys*(t: CountTableRef[A]): A

  ## Iterates over any value in the table `t`.
  iterator values*(t: CountTableRef[A]): int

  ## Iterates over any value in the table `t`. The values can be modified.
  iterator mvalues*(t: CountTableRef[A]): var int
  ## Compute a hash value for use in tables or sets. Equal keys must produce equal hashes.
  proc hash*(s: Table[K,V]): Hash
  ## Compute a hash value for use in tables or sets. Equal keys must produce equal hashes.
  proc hash*(s: OrderedTable[K,V]): Hash
  ## Compute a hash value for use in tables or sets. Equal keys must produce equal hashes.
  proc hash*(s: CountTable[V]): Hash
