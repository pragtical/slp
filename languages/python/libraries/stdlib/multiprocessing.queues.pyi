"""
Import `multiprocessing.queues` for queues support. Its public interface includes `Queue`, `JoinableQueue` and `SimpleQueue`.
"""

class Queue:
  """
  Returns a process shared queue implemented using a pipe and a few locks/semaphores. When a process first puts an item on the queue a feeder thread is started which transfers objects from a buffer into the pipe.
  """

  def put(self, obj: _T, block: bool=True, timeout: float | None=None) -> None:
    """
    Put obj into the queue. If the optional argument *block* is `True` (the default) and *timeout* is `None` (the default), block if necessary until a free slot is available. If *timeout* is a positive number, it blocks at most *timeout* seconds and raises the `queue.Full` exception if no free slot was available within that time.
    """
    ...

  def get(self, block: bool=True, timeout: float | None=None) -> _T:
    """
    Retrieve the current value from `Queue`.
    """
    ...

  def qsize(self) -> int:
    """
    Returns `self._maxsize - self._sem.get_value()`.
    """
    ...

  def empty(self) -> bool:
    """
    Return `True` if the queue is empty, `False` otherwise. Because of multithreading/multiprocessing semantics, this is not reliable.
    """
    ...

  def full(self) -> bool:
    """
    Returns `self._sem._semlock._is_zero()`.
    """
    ...

  def get_nowait(self) -> _T:
    """
    Returns `self.get(False)`.
    """
    ...

  def put_nowait(self, obj: _T) -> None:
    """
    Returns `self.put(obj, False)`.
    """
    ...

  def close(self) -> None:
    """
    Finish using `Queue` and release the resources associated with this instance.
    """
    ...

  def join_thread(self) -> None:
    """
    Join the background thread. This can only be used after `close` has been called. It blocks until the background thread exits, ensuring that all data in the buffer has been flushed to the pipe.
    """
    ...

  def cancel_join_thread(self) -> None:
    """
    Prevent `join_thread` from blocking. In particular, this prevents the background thread from being joined automatically when the process exits -- see `join_thread`.
    """
    ...

class JoinableQueue:
  """
  Instantiating this class may set the global start method. See `global-start-method` for more details.
  """

  def task_done(self) -> None:
    """
    Indicate that a formerly enqueued task is complete. Used by queue consumers. For each `Queue.get` used to fetch a task, a subsequent call to `task_done` tells the queue that the processing on the task is complete.
    """
    ...

  def join(self) -> None:
    """
    If the optional argument *timeout* is `None` (the default), the method blocks until the process whose `join` method is called terminates. If *timeout* is a positive number, it blocks at most *timeout* seconds. Note that the method returns `None` if its process terminates or if the method times out. Check the process's `exitcode` to determine if it terminated.
    """
    ...

class SimpleQueue:
  """
  It is a simplified `Queue` type, very close to a locked `Pipe`.
  """

  def close(self) -> None:
    """
    Finish using `SimpleQueue` and release the resources associated with this instance.
    """
    ...

  def empty(self) -> bool:
    """
    Return `True` if the queue is empty, `False` otherwise. Because of multithreading/multiprocessing semantics, this is not reliable.
    """
    ...

  def get(self) -> _T:
    """
    Retrieve the current value from `SimpleQueue`.
    """
    ...

  def put(self, obj: _T) -> None:
    """
    Put obj into the queue. If the optional argument *block* is `True` (the default) and *timeout* is `None` (the default), block if necessary until a free slot is available. If *timeout* is a positive number, it blocks at most *timeout* seconds and raises the `queue.Full` exception if no free slot was available within that time.
    """
    ...
