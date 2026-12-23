## A synchronization mechanism used to control access to a shared resource by `Thread`s.
class Semaphore extends RefCounted:

  ## Lowers the `Semaphore`, allowing one thread in, or more if `count` is specified.
  func post(count: int = 1) -> void: pass

  ## Like `wait`, but won't block, so if the value is zero, fails immediately and returns `false`. If non-zero, it returns `true` to report success.
  func try_wait() -> bool: pass

  ## Waits for the `Semaphore`, if its value is zero, blocks until non-zero.
  func wait() -> void: pass
