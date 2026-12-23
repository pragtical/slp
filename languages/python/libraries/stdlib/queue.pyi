"""
A multi-producer, multi-consumer queue.
"""

class Full(Exception):
  """
  Exception raised by Queue.put(block=0)/put_nowait().
  """

class ShutDown(Exception):
  """
  Raised when put/get with shut-down queue.
  """

class Queue:
  """
  Create a queue object with a given maximum size.
  """

  maxsize: int
  """
  Read `value.maxsize` on a `Queue` instance. The annotated type is `int`.
  """

  mutex: Lock
  """
  Read `value.mutex` on a `Queue` instance. The annotated type is `Lock`.
  """

  not_empty: Condition
  """
  Read `value.not_empty` on a `Queue` instance. The annotated type is `Condition`.
  """

  not_full: Condition
  """
  Read `value.not_full` on a `Queue` instance. The annotated type is `Condition`.
  """

  all_tasks_done: Condition
  """
  Read `value.all_tasks_done` on a `Queue` instance. The annotated type is `Condition`.
  """

  unfinished_tasks: int
  """
  Read `value.unfinished_tasks` on a `Queue` instance. The annotated type is `int`.
  """

  is_shutdown: bool
  """
  Read `value.is_shutdown` on a `Queue` instance. The annotated type is `bool`.
  """

  queue: Any
  """
  Read `value.queue` on a `Queue` instance. The annotated type is `Any`.
  """

  def empty(self) -> bool:
    """
    Return True if the queue is empty, False otherwise (not reliable!).
    """
    ...

  def full(self) -> bool:
    """
    Return True if the queue is full, False otherwise (not reliable!).
    """
    ...

  def get(self, block: bool=True, timeout: float | None=None) -> _T:
    """
    Remove and return an item from the queue.
    """
    ...

  def get_nowait(self) -> _T:
    """
    Remove and return an item from the queue without blocking.
    """
    ...

  def shutdown(self, immediate: bool=False) -> None:
    """
    Shut-down the queue, making queue gets and puts raise ShutDown.
    """
    ...

  def put(self, item: _T, block: bool=True, timeout: float | None=None) -> None:
    """
    Put an item into the queue.
    """
    ...

  def put_nowait(self, item: _T) -> None:
    """
    Put an item into the queue without blocking.
    """
    ...

  def join(self) -> None:
    """
    Blocks until all items in the Queue have been gotten and processed.
    """
    ...

  def qsize(self) -> int:
    """
    Return the approximate size of the queue (not reliable!).
    """
    ...

  def task_done(self) -> None:
    """
    Indicate that a formerly enqueued task is complete.
    """
    ...

class PriorityQueue:
  """
  Variant of Queue that retrieves open entries in priority order (lowest first).
  """

  queue: list[SupportsRichComparisonT]
  """
  Read `value.queue` on a `PriorityQueue` instance. The annotated type is `list[SupportsRichComparisonT]`.
  """

class LifoQueue:
  """
  Variant of Queue that retrieves most recently added entries first.
  """

  queue: list[_T]
  """
  Read `value.queue` on a `LifoQueue` instance. The annotated type is `list[_T]`.
  """

class Empty(Exception):
  """
  Exception raised when non-blocking `Queue.get` (or
  """

class SimpleQueue:
  """
  Constructor for an unbounded `FIFO (first-in, first-out)` queue. Simple queues lack advanced functionality such as task tracking.
  """

  def empty(self) -> bool:
    """
    Return `True` if the queue is empty, `False` otherwise.  If empty() returns `False` it doesn't guarantee that a subsequent call to get() will not block.
    """
    ...

  def get(self, block: bool=True, timeout: float | None=None) -> _T:
    """
    Remove and return an item from the queue.  If optional args *block* is true and *timeout* is `None` (the default), block if necessary until an item is available. If *timeout* is a positive number, it blocks at most *timeout* seconds and raises the `Empty` exception if no item was available within that time. Otherwise (*block* is false), return an item if one is immediately available, else raise the `Empty` exception (*timeout* is ignored in that case).
    """
    ...

  def get_nowait(self) -> _T:
    """
    Equivalent to `get(False)`.
    """
    ...

  def put(self, item: _T, block: bool=True, timeout: float | None=None) -> None:
    """
    Put *item* into the queue.  The method never blocks and always succeeds (except for potential low-level errors such as failure to allocate memory). The optional args *block* and *timeout* are ignored and only provided for compatibility with `Queue.put`.
    """
    ...

  def put_nowait(self, item: _T) -> None:
    """
    Equivalent to `put(item, block=False)`, provided for compatibility with
    """
    ...

  def qsize(self) -> int:
    """
    Return the approximate size of the queue.  Note, qsize() > 0 doesn't guarantee that a subsequent get() will not block.
    """
    ...
