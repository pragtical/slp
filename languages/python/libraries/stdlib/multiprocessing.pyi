"""
Process-based parallelism.
"""

RawValue: context._default_context.RawValue
"""
Declared as `RawValue = context._default_context.RawValue`.
"""

RawArray: context._default_context.RawArray
"""
Declared as `RawArray = context._default_context.RawArray`.
"""

Value: context._default_context.Value
"""
Declared as `Value = context._default_context.Value`.
"""

Array: context._default_context.Array
"""
Declared as `Array = context._default_context.Array`.
"""

Barrier: context._default_context.Barrier
"""
Declared as `Barrier = context._default_context.Barrier`.
"""

BoundedSemaphore: context._default_context.BoundedSemaphore
"""
Declared as `BoundedSemaphore = context._default_context.BoundedSemaphore`.
"""

Condition: context._default_context.Condition
"""
Declared as `Condition = context._default_context.Condition`.
"""

Event: context._default_context.Event
"""
Declared as `Event = context._default_context.Event`.
"""

Lock: context._default_context.Lock
"""
Declared as `Lock = context._default_context.Lock`.
"""

RLock: context._default_context.RLock
"""
Declared as `RLock = context._default_context.RLock`.
"""

Semaphore: context._default_context.Semaphore
"""
Declared as `Semaphore = context._default_context.Semaphore`.
"""

Pipe: context._default_context.Pipe
"""
Declared as `Pipe = context._default_context.Pipe`.
"""

Pool: context._default_context.Pool
"""
Declared as `Pool = context._default_context.Pool`.
"""

allow_connection_pickling: context._default_context.allow_connection_pickling
"""
Declared as `allow_connection_pickling = context._default_context.allow_connection_pickling`.
"""

cpu_count: context._default_context.cpu_count
"""
Declared as `cpu_count = context._default_context.cpu_count`.
"""

get_logger: context._default_context.get_logger
"""
Declared as `get_logger = context._default_context.get_logger`.
"""

log_to_stderr: context._default_context.log_to_stderr
"""
Declared as `log_to_stderr = context._default_context.log_to_stderr`.
"""

Manager: context._default_context.Manager
"""
Declared as `Manager = context._default_context.Manager`.
"""

set_executable: context._default_context.set_executable
"""
Declared as `set_executable = context._default_context.set_executable`.
"""

set_forkserver_preload: context._default_context.set_forkserver_preload
"""
Declared as `set_forkserver_preload = context._default_context.set_forkserver_preload`.
"""

get_all_start_methods: context._default_context.get_all_start_methods
"""
Declared as `get_all_start_methods = context._default_context.get_all_start_methods`.
"""

get_start_method: context._default_context.get_start_method
"""
Declared as `get_start_method = context._default_context.get_start_method`.
"""

set_start_method: context._default_context.set_start_method
"""
Declared as `set_start_method = context._default_context.set_start_method`.
"""

get_context: context._default_context.get_context
"""
Declared as `get_context = context._default_context.get_context`.
"""

class AuthenticationError(ProcessError):
  """
  Raised when there is an authentication error.
  """

class BufferTooShort(ProcessError):
  """
  Exception raised by `Connection.recv_bytes_into` when the supplied buffer object is too small for the message read.
  """

class Process(BaseProcess):
  """
  Process objects represent activity that is run in a separate process. The
  """

class ProcessError(Exception):
  """
  The base class of all `!multiprocessing` exceptions.
  """

class TimeoutError(ProcessError):
  """
  Raised by methods with a timeout when the timeout expires.
  """

def active_children() -> list[BaseProcess]:
  """
  Return list of all live children of the current process.
  """
  ...

def current_process() -> BaseProcess:
  """
  Return the `Process` object corresponding to the current process.
  """
  ...

def parent_process() -> BaseProcess | None:
  """
  Return the `Process` object corresponding to the parent process of the `current_process`. For the main process, `parent_process` will be `None`.
  """
  ...

class JoinableQueue:
  """
  Use `multiprocessing.JoinableQueue` in annotations or in `isinstance(value, multiprocessing.JoinableQueue)` for runtime classes.
  """

  def task_done(self) -> None:
    """
    Indicate that a formerly enqueued task is complete. Used by queue consumers.  For each `Queue.get` used to fetch a task, a subsequent call to `task_done` tells the queue that the processing on the task is complete.
    """
    ...

  def join(self) -> None:
    """
    Block until all items in the queue have been gotten and processed.
    """
    ...

class Queue:
  """
  Returns a process shared queue implemented using a pipe and a few locks/semaphores.  When a process first puts an item on the queue a feeder thread is started which transfers objects from a buffer into the pipe.
  """

  def put(self, obj: _T, block: bool=True, timeout: float | None=None) -> None:
    """
    Put obj into the queue.  If the optional argument *block* is `True` (the default) and *timeout* is `None` (the default), block if necessary until a free slot is available.  If *timeout* is a positive number, it blocks at most *timeout* seconds and raises the `queue.Full` exception if no free slot was available within that time.
    """
    ...

  def get(self, block: bool=True, timeout: float | None=None) -> _T:
    """
    Remove and return an item from the queue.  If optional args *block* is `True` (the default) and *timeout* is `None` (the default), block if necessary until an item is available.  If *timeout* is a positive number, it blocks at most *timeout* seconds and raises the `queue.Empty` exception if no item was available within that time.  Otherwise (block is `False`), return an item if one is immediately available, else raise the
    """
    ...

  def qsize(self) -> int:
    """
    Return the approximate size of the queue.  Because of multithreading/multiprocessing semantics, this number is not reliable.
    """
    ...

  def empty(self) -> bool:
    """
    Return `True` if the queue is empty, `False` otherwise.  Because of multithreading/multiprocessing semantics, this is not reliable.
    """
    ...

  def full(self) -> bool:
    """
    Return `True` if the queue is full, `False` otherwise.  Because of multithreading/multiprocessing semantics, this is not reliable.
    """
    ...

  def get_nowait(self) -> _T:
    """
    Equivalent to `get(False)`.
    """
    ...

  def put_nowait(self, obj: _T) -> None:
    """
    Equivalent to `put(obj, False)`.
    """
    ...

  def close(self) -> None:
    """
    Close the queue: release internal resources.
    """
    ...

  def join_thread(self) -> None:
    """
    Join the background thread.  This can only be used after `close` has been called.  It blocks until the background thread exits, ensuring that all data in the buffer has been flushed to the pipe.
    """
    ...

  def cancel_join_thread(self) -> None:
    """
    Prevent `join_thread` from blocking.  In particular, this prevents the background thread from being joined automatically when the process exits -- see `join_thread`.
    """
    ...

class SimpleQueue:
  """
  It is a simplified `Queue` type, very close to a locked `Pipe`.
  """

  def close(self) -> None:
    """
    Close the queue: release internal resources.
    """
    ...

  def empty(self) -> bool:
    """
    Return `True` if the queue is empty, `False` otherwise.
    """
    ...

  def get(self) -> _T:
    """
    Remove and return an item from the queue.
    """
    ...

  def put(self, obj: _T) -> None:
    """
    Put *item* into the queue.
    """
    ...

def freeze_support() -> None:
  """
  Add support for when a program which uses `!multiprocessing` has been frozen to produce an executable.  (Has been tested with **py2exe**, **PyInstaller** and **cx_Freeze**.)
  """
  ...
