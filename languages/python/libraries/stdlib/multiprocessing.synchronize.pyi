"""
Import `multiprocessing.synchronize` for synchronize support. Its public interface includes `Barrier`, `Condition`, `Event` and `SemLock`.
"""

class Barrier:
  """
  Implements a Barrier.
  """

class Condition:
  """
  A condition variable: an alias for `threading.Condition`.
  """

  def notify(self, n: int=1) -> None:
    """
    Notify for `Condition`. For a `Condition` instance, call `obj.notify(n)`.
    """
    ...

  def notify_all(self) -> None:
    """
    Delegates to `self.notify(n=sys.maxsize)`.
    """
    ...

  def wait(self, timeout: float | None=None) -> bool:
    """
    Wait until the result is available or until *timeout* seconds pass.
    """
    ...

  def wait_for(self, predicate: Callable[[], bool], timeout: float | None=None) -> bool:
    """
    Wait for using `Condition`. The result is returned as `bool`.
    """
    ...

  def acquire(self, block: bool=True, timeout: float | None=None) -> bool:
    """
    Acquire a lock, blocking or non-blocking.
    """
    ...

  def release(self) -> None:
    """
    Release a lock. This can be called from any process or thread, not only the process or thread which originally acquired the lock.
    """
    ...

class Event:
  """
  A clone of `threading.Event`.
  """

  def is_set(self) -> bool:
    """
    Return whether `Event` is set.
    """
    ...

  def set(self) -> None:
    """
    Update the value held by `Event`.
    """
    ...

  def clear(self) -> None:
    """
    Discard the entries held by `Event`.
    """
    ...

  def wait(self, timeout: float | None=None) -> bool:
    """
    Wait until the result is available or until *timeout* seconds pass.
    """
    ...

class SemLock:
  """
  Represents sem lock in `multiprocessing.synchronize`. Use `acquire`, `release` and `locked` to work with an instance.
  """

  def acquire(self, block: bool=True, timeout: float | None=None) -> bool:
    """
    Acquire a lock, blocking or non-blocking.
    """
    ...

  def release(self) -> None:
    """
    Release a lock. This can be called from any process or thread, not only the process or thread which originally acquired the lock.
    """
    ...

  def locked(self) -> bool:
    """
    Returns `self._semlock._is_zero()`.
    """
    ...

class Lock(SemLock):
  """
  A non-recursive lock object: a close analog of `threading.Lock`. Once a process or thread has acquired a lock, subsequent attempts to acquire it from any process or thread will block until it is released; any process or thread may release it. The concepts and behaviors of `threading.Lock` as it applies to threads are replicated here in `multiprocessing.Lock` as it applies to either processes or threads, except as noted.
  """

class RLock(SemLock):
  """
  A recursive lock object: a close analog of `threading.RLock`. A recursive lock must be released by the process or thread that acquired it. Once a process or thread has acquired a recursive lock, the same process or thread may acquire it again without blocking; that process or thread must release it once for each time it has been acquired.
  """

class Semaphore(SemLock):
  """
  A semaphore object: a close analog of `threading.Semaphore`.
  """

  def get_value(self) -> int:
    """
    Returns current value of Semaphore.
    """
    ...

class BoundedSemaphore(Semaphore):
  """
  A bounded semaphore object: a close analog of `threading.BoundedSemaphore`.
  """
