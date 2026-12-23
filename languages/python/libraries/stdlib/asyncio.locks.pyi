"""
Synchronization primitives.
"""

class Lock(_LoopBoundMixin):
  """
  Primitive lock objects.
  """

  def locked(self) -> bool:
    """
    Return True if lock is acquired.
    """
    ...

  async def acquire(self) -> Literal[True]:
    """Acquire a lock."""
    ...

  def release(self) -> None:
    """
    Release a lock.
    """
    ...

class Event(_LoopBoundMixin):
  """
  Asynchronous equivalent to threading.Event.
  """

  def is_set(self) -> bool:
    """
    Return True if and only if the internal flag is true.
    """
    ...

  def set(self) -> None:
    """
    Set the internal flag to true. All tasks waiting for it to become true are awakened. Tasks that call wait() once the flag is true will not block at all.
    """
    ...

  def clear(self) -> None:
    """
    Reset the internal flag to false. Subsequently, tasks calling wait() will block until set() is called to set the internal flag to true again.
    """
    ...

  async def wait(self) -> Literal[True]:
    """Block until the internal flag is true."""
    ...

class Condition(_LoopBoundMixin):
  """
  Asynchronous equivalent to threading.Condition.
  """

  def locked(self) -> bool:
    """
    Locked using `Condition`. The result is returned as `bool`.
    """
    ...

  async def acquire(self) -> Literal[True]:
    """Acquire the underlying lock."""
    ...

  def release(self) -> None:
    """
    Release using `Condition`. Use `locks.Condition.release` from `asyncio.locks`.
    """
    ...

  async def wait(self) -> Literal[True]:
    """Wait until notified."""
    ...

  async def wait_for(self, predicate: Callable[[], _T]) -> _T:
    """Wait until a predicate becomes true."""
    ...

  def notify(self, n: int=1) -> None:
    """
    By default, wake up one task waiting on this condition, if any. If the calling task has not acquired the lock when this method is called, a RuntimeError is raised.
    """
    ...

  def notify_all(self) -> None:
    """
    Wake up all tasks waiting on this condition. This method acts like notify(), but wakes up all waiting tasks instead of one. If the calling task has not acquired the lock when this method is called, a RuntimeError is raised.
    """
    ...

class Semaphore(_LoopBoundMixin):
  """
  A Semaphore implementation.
  """

  def locked(self) -> bool:
    """
    Returns True if semaphore cannot be acquired immediately.
    """
    ...

  async def acquire(self) -> Literal[True]:
    """Acquire a semaphore."""
    ...

  def release(self) -> None:
    """
    Release a semaphore, incrementing the internal counter by one.
    """
    ...

class BoundedSemaphore(Semaphore):
  """
  A bounded semaphore implementation.
  """

class Barrier(_LoopBoundMixin):
  """
  Asyncio equivalent to threading.Barrier
  """

  async def wait(self) -> int:
    """Wait for the barrier."""
    ...

  async def abort(self) -> None:
    """Place the barrier into a 'broken' state."""
    ...

  async def reset(self) -> None:
    """Reset the barrier to the initial state."""
    ...

  parties: int
  """
  Return the number of tasks required to trip the barrier.
  """

  n_waiting: int
  """
  Return the number of tasks currently waiting at the barrier.
  """

  broken: bool
  """
  Return True if the barrier is in a broken state.
  """
