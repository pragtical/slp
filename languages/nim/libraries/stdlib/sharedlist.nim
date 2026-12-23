import std/sharedlist

## Shared list support.
module sharedlist

  ## Iterates over the list. If `action` returns true, the current item is removed from the list.
  proc iterAndMutate*(x: var SharedList[A]; action: proc(x: A): bool)
  ## Iterate over the stored elements in order. Use in a `for` loop to consume them one at a time.
  iterator items*(x: var SharedList[A]): A
  ## Append a value after the last occupied position, growing the logical length.
  proc add*(x: var SharedList[A]; y: A)
  ## Initialize the receiver before first use. Pair with its cleanup operation when the receiver owns allocated storage.
  proc init*(t: var SharedList[A])
  ## Remove all current entries so the collection can be reused.
  proc clear*(t: var SharedList[A])
  ## Release the synchronization and shared storage owned by this collection after all users have stopped accessing it.
  proc deinitSharedList*(t: var SharedList[A])
