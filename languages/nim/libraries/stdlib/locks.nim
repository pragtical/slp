import std/locks

## This module contains Nim's support for locks and condition vars.
module locks

  ## Initializes the given lock.
  proc initLock*(lock: var Lock)

  ## Frees the resources associated with the lock.
  proc deinitLock*(lock: Lock)

  ## Tries to acquire the given lock. Returns `true` on success.
  proc tryAcquire*(lock: var Lock): bool

  ## Acquires the given lock.
  proc acquire*(lock: var Lock)

  ## Releases the given lock.
  proc release*(lock: var Lock)

  ## Initializes the given condition variable.
  proc initCond*(cond: var Cond)

  ## Frees the resources associated with the condition variable.
  proc deinitCond*(cond: Cond)

  ## Waits on the condition variable `cond`.
  proc wait*(cond: var Cond, lock: var Lock)

  ## Sends a signal to the condition variable `cond`.
  proc signal*(cond: var Cond)

  ## Unblocks all threads currently blocked on the specified condition variable `cond`.
  proc broadcast*(cond: var Cond)

  ## Acquires the given lock, executes the statements in body and releases the lock after the statements finish executing.
  template withLock*(a: Lock, body: untyped)
