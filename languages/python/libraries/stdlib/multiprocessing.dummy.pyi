"""
Import `multiprocessing.dummy` for dummy support. Its public interface includes `DummyProcess`, `Namespace`, `Value` and `Array`.
"""

JoinableQueue: Queue
"""
Declared as `JoinableQueue = Queue`.
"""

class DummyProcess:
  """
  Represents dummy process in `multiprocessing.dummy`. Use `exitcode` to work with an instance.
  """

  exitcode: Literal[0] | None
  """
  The child's exit code. This will be `None` if the process has not yet terminated.
  """

Process: DummyProcess
"""
Declared as `Process = DummyProcess`.
"""

class Namespace:
  """
  Create a shared `Namespace` object and return a proxy for it.
  """

class Value:
  """
  Return a `ctypes` object allocated from shared memory. By default the return value is actually a synchronized wrapper for the object. The object itself can be accessed via the *value* attribute of a `Value`.
  """

  value: Any
  """
  Read `value.value` on a `Value` instance. The annotated type is `Any`.
  """

def Array(typecode: Any, sequence: Sequence[Any], lock: Any=True) -> array.array[Any]:
  """
  Returns `array.array(typecode, sequence)`.
  """
  ...

def Manager() -> Any:
  """
  Returns `sys.modules[__name__]`.
  """
  ...

def Pool(processes: int | None=None, initializer: Callable[..., object] | None=None, initargs: Iterable[Any]=()) -> Any:
  """
  A process pool object which controls a pool of worker processes to which jobs can be submitted. It supports asynchronous results with timeouts and callbacks and has a parallel map implementation.
  """
  ...

def active_children() -> list[Any]:
  """
  Return list of all live children of the current process.
  """
  ...

current_process: threading.current_thread
"""
Declared as `current_process = threading.current_thread`.
"""

def freeze_support() -> None:
  """
  Add support for when a program which uses `!multiprocessing` has been frozen to produce an executable. (Has been tested with **py2exe**, **PyInstaller** and **cx_Freeze**.)
  """
  ...

def shutdown() -> None:
  """
  Stop the process used by the manager. This is only available if `start` has been used to start the server process.
  """
  ...

class Queue:
  """
  Returns a process shared queue implemented using a pipe and a few locks/semaphores.  When a process first puts an item on the queue a feeder thread is started which transfers objects from a buffer into the pipe.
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
    Return `True` if the queue is empty, `False` otherwise.  Because of multithreading/multiprocessing semantics, this is not reliable.
    """
    ...

  def full(self) -> bool:
    """
    Return `True` if the queue is full, `False` otherwise.  Because of multithreading/multiprocessing semantics, this is not reliable.
    """
    ...

  def get(self, block: bool=True, timeout: float | None=None) -> _T:
    """
    Remove and return an item from the queue.  If optional args *block* is `True` (the default) and *timeout* is `None` (the default), block if necessary until an item is available.  If *timeout* is a positive number, it blocks at most *timeout* seconds and raises the `queue.Empty` exception if no item was available within that time.  Otherwise (block is `False`), return an item if one is immediately available, else raise the
    """
    ...

  def get_nowait(self) -> _T:
    """
    Equivalent to `get(False)`.
    """
    ...

  def shutdown(self, immediate: bool=False) -> None:
    """
    Call `obj.shutdown(immediate)` on a `Queue` instance. The operation returns no value.
    """
    ...

  def put(self, item: _T, block: bool=True, timeout: float | None=None) -> None:
    """
    Put obj into the queue.  If the optional argument *block* is `True` (the default) and *timeout* is `None` (the default), block if necessary until a free slot is available.  If *timeout* is a positive number, it blocks at most *timeout* seconds and raises the `queue.Full` exception if no free slot was available within that time.
    """
    ...

  def put_nowait(self, item: _T) -> None:
    """
    Equivalent to `put(obj, False)`.
    """
    ...

  def join(self) -> None:
    """
    Call `obj.join()` on a `Queue` instance. The operation returns no value.
    """
    ...

  def qsize(self) -> int:
    """
    Return the approximate size of the queue.  Because of multithreading/multiprocessing semantics, this number is not reliable.
    """
    ...

  def task_done(self) -> None:
    """
    Call `obj.task_done()` on a `Queue` instance. The operation returns no value.
    """
    ...

class Barrier:
  """
  A barrier object: a clone of `threading.Barrier`.
  """

  parties: int
  """
  Read `value.parties` on a `Barrier` instance. The annotated type is `int`.
  """

  n_waiting: int
  """
  Read `value.n_waiting` on a `Barrier` instance. The annotated type is `int`.
  """

  broken: bool
  """
  Read `value.broken` on a `Barrier` instance. The annotated type is `bool`.
  """

  def wait(self, timeout: float | None=None) -> int:
    """
    Call `obj.wait(timeout)` on a `Barrier` instance. The annotated result is `int`.
    """
    ...

  def reset(self) -> None:
    """
    Call `obj.reset()` on a `Barrier` instance. The operation returns no value.
    """
    ...

  def abort(self) -> None:
    """
    Call `obj.abort()` on a `Barrier` instance. The operation returns no value.
    """
    ...

class BoundedSemaphore(Semaphore):
  """
  A bounded semaphore object: a close analog of
  """

class Condition:
  """
  A condition variable: an alias for `threading.Condition`.
  """

  def acquire(self, blocking: bool=True, timeout: float=-1) -> bool:
    """
    Call `obj.acquire(blocking, timeout)` on a `Condition` instance. The annotated result is `bool`.
    """
    ...

  def release(self) -> None:
    """
    Call `obj.release()` on a `Condition` instance. The operation returns no value.
    """
    ...

  def locked(self) -> bool:
    """
    Call `obj.locked()` on a `Condition` instance. The annotated result is `bool`.
    """
    ...

  def wait(self, timeout: float | None=None) -> bool:
    """
    Call `obj.wait(timeout)` on a `Condition` instance. The annotated result is `bool`.
    """
    ...

  def wait_for(self, predicate: Callable[[], _T], timeout: float | None=None) -> _T:
    """
    Call `obj.wait_for(predicate, timeout)` on a `Condition` instance. The annotated result is `_T`.
    """
    ...

  def notify(self, n: int=1) -> None:
    """
    Call `obj.notify(n)` on a `Condition` instance. The operation returns no value.
    """
    ...

  def notify_all(self) -> None:
    """
    Call `obj.notify_all()` on a `Condition` instance. The operation returns no value.
    """
    ...

  def notifyAll(self) -> None:
    """
    Call `obj.notifyAll()` on a `Condition` instance. The operation returns no value.
    """
    ...

class Event:
  """
  A clone of `threading.Event`.
  """

  def is_set(self) -> bool:
    """
    Call `obj.is_set()` on a `Event` instance. The annotated result is `bool`.
    """
    ...

  def isSet(self) -> bool:
    """
    Call `obj.isSet()` on a `Event` instance. The annotated result is `bool`.
    """
    ...

  def set(self) -> None:
    """
    Call `obj.set()` on a `Event` instance. The operation returns no value.
    """
    ...

  def clear(self) -> None:
    """
    Call `obj.clear()` on a `Event` instance. The operation returns no value.
    """
    ...

  def wait(self, timeout: float | None=None) -> bool:
    """
    Call `obj.wait(timeout)` on a `Event` instance. The annotated result is `bool`.
    """
    ...

Lock: _thread.LockType
"""
Declared as `Lock = _thread.LockType`.
"""

RLock: _thread.RLock
"""
Declared as `RLock = _thread.RLock`.
"""

class Semaphore:
  """
  A semaphore object: a close analog of `threading.Semaphore`.
  """

  def acquire(self, blocking: bool=True, timeout: float | None=None) -> bool:
    """
    Call `obj.acquire(blocking, timeout)` on a `Semaphore` instance. The annotated result is `bool`.
    """
    ...

  def release(self, n: int=1) -> None:
    """
    Call `obj.release(n)` on a `Semaphore` instance. The operation returns no value.
    """
    ...

def Pipe(duplex: bool=True) -> tuple[Connection, Connection]:
  """
  Returns a pair `(conn1, conn2)` of
  """
  ...
