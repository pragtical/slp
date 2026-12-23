## A binary `Semaphore` for synchronization of multiple `Thread`s.
class Mutex extends RefCounted:

  ## Locks this `Mutex`, blocks until it is unlocked by the current owner.
  func lock() -> void: pass

  ## Tries locking this `Mutex`, but does not block. Returns `true` on success, `false` otherwise.
  func try_lock() -> bool: pass

  ## Unlocks this `Mutex`, leaving it to other threads.
  func unlock() -> void: pass
