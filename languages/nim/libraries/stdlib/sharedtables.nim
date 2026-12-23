import std/sharedtables

## Shared table support for Nim. Use plain old non GC'ed keys and values or you'll be in trouble. Uses a single lock to protect the table, lockfree implementations welcome but if lock contention is so high that you need a lockfree hash table, you're doing it wrong.
module sharedtables

  ## Retrieves the value at `t[key]`. The value can be modified. If `key` is not in `t`, the `KeyError` exception is raised.
  proc mget*(t: var SharedTable[A, B], key: A): var B

  ## Retrieves value at `t[key]` or puts `val` if not present, either way returning a value which can be modified. **Note**: This is inherently unsafe in the context of multi-threading since it returns a pointer to `B`.
  proc mgetOrPut*(t: var SharedTable[A, B], key: A, val: B): var B

  ## Returns true if `key` is in the table, otherwise inserts `value`.
  proc hasKeyOrPut*(t: var SharedTable[A, B], key: A, val: B): bool

  ## Puts a new (key, value)-pair into `t` even if `t[key]` already exists. This can introduce duplicate keys into the table!
  proc add*(t: var SharedTable[A, B], key: A, val: B)

  ## Deletes `key` from hash table `t`.
  proc del*(t: var SharedTable[A, B], key: A)

  ## Number of elements in `t`.
  proc len*(t: var SharedTable[A, B]): int

  ## Creates a new hash table that is empty.
  proc init*(t: var SharedTable[A, B], initialSize = 32)
  ## Release the synchronization and shared storage owned by this collection after all users have stopped accessing it.
  proc deinitSharedTable*(t: var SharedTable[A, B])
