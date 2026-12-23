"""
Import `asyncio.queues` for queues support. Its public interface includes `QueueEmpty`, `QueueFull`, `QueueShutDown` and `Queue`.
"""

class QueueEmpty(Exception):
  """
  Raised when Queue.get_nowait() is called on an empty Queue.
  """

class QueueFull(Exception):
  """
  Raised when the Queue.put_nowait() method is called on a full Queue.
  """

class QueueShutDown(Exception):
  """
  Raised when putting on to or getting from a shut-down Queue.
  """

class Queue(_LoopBoundMixin):
  """
  A queue, useful for coordinating producer and consumer coroutines.
  """

  def qsize(self) -> int:
    """
    Number of items in the queue.
    """
    ...

  maxsize: int
  """
  Number of items allowed in the queue.
  """

  def empty(self) -> bool:
    """
    Return True if the queue is empty, False otherwise.
    """
    ...

  def full(self) -> bool:
    """
    Return True if there are maxsize items in the queue.
    """
    ...

  async def put(self, item: _T) -> None:
    """Put an item into the queue."""
    ...

  def put_nowait(self, item: _T) -> None:
    """
    Put an item into the queue without blocking.
    """
    ...

  async def get(self) -> _T:
    """Remove and return an item from the queue."""
    ...

  def get_nowait(self) -> _T:
    """
    Remove and return an item from the queue.
    """
    ...

  async def join(self) -> None:
    """Block until all items in the queue have been gotten and processed."""
    ...

  def task_done(self) -> None:
    """
    Indicate that a formerly enqueued task is complete.
    """
    ...

  def shutdown(self, immediate: bool=False) -> None:
    """
    Shut-down the queue, making queue gets and puts raise QueueShutDown.
    """
    ...

class PriorityQueue:
  """
  A subclass of Queue; retrieves entries in priority order (lowest first).
  """

class LifoQueue:
  """
  A subclass of Queue that retrieves most recently added entries first.
  """
