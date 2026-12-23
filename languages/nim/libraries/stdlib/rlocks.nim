import std/rlocks

## This module contains Nim's support for reentrant locks.
module rlocks

  ## Initializes the given lock.
  proc initRLock*(lock: var RLock)

  ## Frees the resources associated with the lock.
  proc deinitRLock*(lock: RLock)

  ## Tries to acquire the given lock. Returns `true` on success.
  proc tryAcquire*(lock: var RLock): bool

  ## Acquires the given lock.
  proc acquire*(lock: var RLock)

  ## Releases the given lock.
  proc release*(lock: var RLock)

  ## Acquires the given lock and then executes the code.
  template withRLock*(lock: RLock, code: untyped)
