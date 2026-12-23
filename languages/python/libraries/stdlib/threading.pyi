"""
Thread module emulating a subset of Java's threading model.
"""

def active_count() -> int:
  """
  Return the number of Thread objects currently alive.
  """
  ...

def activeCount() -> int:
  """
  Return the number of Thread objects currently alive.
  """
  ...

def current_thread() -> Thread:
  """
  Return the current Thread object, corresponding to the caller's thread of control.
  """
  ...

def currentThread() -> Thread:
  """
  Return the current Thread object, corresponding to the caller's thread of control.
  """
  ...

def get_ident() -> int:
  """
  Return a non-zero integer that uniquely identifies the current thread amongst other threads that exist simultaneously. This may be used to identify per-thread resources. Even though on some platforms threads identities may appear to be allocated consecutive numbers starting at 1, this behavior should not be relied upon, and the number should be seen purely as a magic cookie.
  """
  ...

def enumerate() -> list[Thread]:
  """
  Return a list of all Thread objects currently alive.
  """
  ...

def main_thread() -> Thread:
  """
  Return the main thread object.
  """
  ...

def settrace(func: TraceFunction | None) -> None:
  """
  Set a trace function for all threads started from the threading module.
  """
  ...

def setprofile(func: ProfileFunction | None) -> None:
  """
  Set a profile function for all threads started from the threading module.
  """
  ...

def setprofile_all_threads(func: ProfileFunction | None) -> None:
  """
  Set a profile function for all threads started from the threading module and all Python threads that are currently executing.
  """
  ...

def settrace_all_threads(func: TraceFunction | None) -> None:
  """
  Set a trace function for all threads started from the threading module and all Python threads that are currently executing.
  """
  ...

def gettrace() -> TraceFunction | None:
  """
  Get the trace function as set by threading.settrace().
  """
  ...

def getprofile() -> ProfileFunction | None:
  """
  Get the profiler function as set by threading.setprofile().
  """
  ...

class serialize_iterator:
  """
  Represents serialize iterator in `threading`. Use `send`, `throw` and `close` to work with an instance.
  """

  def send(self, value: Any, /) -> _T:
    """
    Send using `serialize_iterator`. The result is returned as `_T`.
    """
    ...

  def throw(self, typ: type[BaseException], val: BaseException | object=..., tb: TracebackType | None=...) -> _T:
    """
    Throw using `serialize_iterator`. The result is returned as `_T`.
    """
    ...

  def close(self) -> None:
    """
    Finish using `serialize_iterator` and release the resources associated with this instance.
    """
    ...

def synchronized_iterator(func: Callable[..., Iterable[_T]]) -> Callable[..., Iterator[_T]]:
  """
  Synchronized iterator using `threading`. The result is returned as `Callable[..., Iterator[_T]]`.
  """
  ...

def concurrent_tee(iterable: Iterable[_T], n: int=2) -> tuple[Iterator[_T], ...]:
  """
  Concurrent tee for `threading`. Call `threading.concurrent_tee(iterable, n)`.
  """
  ...

def stack_size(size: int=0, /) -> int:
  """
  Return the thread stack size used when creating new threads. The optional size argument specifies the stack size (in bytes) to be used for subsequently created threads, and must be 0 (use platform or configured default) or a positive integer value of at least 32,768 (32k). If changing the thread stack size is unsupported, a ThreadError exception is raised.
  """
  ...

TIMEOUT_MAX: float
"""
The maximum value allowed for the *timeout* parameter of blocking functions (`Lock.acquire`, `RLock.acquire`, `Condition.wait`, etc.). Specifying a timeout greater than this value will raise an
"""

ThreadError: _thread.error
"""
Declared as `ThreadError = _thread.error`.
"""

local: _thread._local
"""
Declared as `local = _thread._local`.
"""

class Thread:
  """
  A class that represents a thread of control.
  """

  name: str
  """
  A string used for identification purposes only. It has no semantics. Multiple threads may be given the same name.  The initial name is set by the constructor.
  """

  ident: int | None
  """
  The 'thread identifier' of this thread or `None` if the thread has not been started.  This is a nonzero integer.  See the `get_ident` function.  Thread identifiers may be recycled when a thread exits and another thread is created.  The identifier is available even after the thread has exited.
  """

  daemon: bool
  """
  A boolean value indicating whether this thread is a daemon thread (`True`) or not (`False`).  This must be set before `Thread.start` is called, otherwise `RuntimeError` is raised.  Its initial value is inherited from the creating thread; the main thread is not a daemon thread and therefore all threads created in the main thread default to
  """

  def start(self) -> None:
    """
    Start the thread's activity.
    """
    ...

  def run(self) -> None:
    """
    Method representing the thread's activity.
    """
    ...

  def join(self, timeout: float | None=None) -> None:
    """
    Wait until the thread terminates.
    """
    ...

  native_id: int | None
  """
  The Thread ID (`TID`) of this thread, as assigned by the OS (kernel). This is a non-negative integer, or `None` if the thread has not been started. See the `get_native_id` function. This value may be used to uniquely identify this particular thread system-wide (until the thread terminates, after which the value may be recycled by the OS).
  """

  def is_alive(self) -> bool:
    """
    Return whether the thread is alive.
    """
    ...

  def isDaemon(self) -> bool:
    """
    Return whether this thread is a daemon.
    """
    ...

  def setDaemon(self, daemonic: bool) -> None:
    """
    Set whether this thread is a daemon.
    """
    ...

  def getName(self) -> str:
    """
    Return a string used for identification purposes only.
    """
    ...

  def setName(self, name: str) -> None:
    """
    Set the name string for this thread.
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

class Condition:
  """
  Class that implements a condition variable.
  """

  def acquire(self, blocking: bool=True, timeout: float=-1) -> bool:
    """
    Acquire the underlying lock. This method calls the corresponding method on the underlying lock; the return value is whatever that method returns.
    """
    ...

  def release(self) -> None:
    """
    Release the underlying lock. This method calls the corresponding method on the underlying lock; there is no return value.
    """
    ...

  def locked(self) -> bool:
    """
    Return a boolean indicating whether this object is locked right now.
    """
    ...

  def wait(self, timeout: float | None=None) -> bool:
    """
    Wait until notified or until a timeout occurs.
    """
    ...

  def wait_for(self, predicate: Callable[[], _T], timeout: float | None=None) -> _T:
    """
    Wait until a condition evaluates to True.
    """
    ...

  def notify(self, n: int=1) -> None:
    """
    Wake up one or more threads waiting on this condition, if any.
    """
    ...

  def notify_all(self) -> None:
    """
    Wake up all threads waiting on this condition.
    """
    ...

  def notifyAll(self) -> None:
    """
    Wake up all threads waiting on this condition.
    """
    ...

class Semaphore:
  """
  This class implements semaphore objects.
  """

  def acquire(self, blocking: bool=True, timeout: float | None=None) -> bool:
    """
    Acquire a semaphore, decrementing the internal counter by one.
    """
    ...

  def release(self, n: int=1) -> None:
    """
    Release a semaphore, incrementing the internal counter by one or more.
    """
    ...

class BoundedSemaphore(Semaphore):
  """
  Implements a bounded semaphore.
  """

class Event:
  """
  Class implementing event objects.
  """

  def is_set(self) -> bool:
    """
    Return true if and only if the internal flag is true.
    """
    ...

  def isSet(self) -> bool:
    """
    Return true if and only if the internal flag is true.
    """
    ...

  def set(self) -> None:
    """
    Set the internal flag to true.
    """
    ...

  def clear(self) -> None:
    """
    Reset the internal flag to false.
    """
    ...

  def wait(self, timeout: float | None=None) -> bool:
    """
    Block until the internal flag is true.
    """
    ...

excepthook: Callable[[_ExceptHookArgs], object]
"""
Handle uncaught exception raised by `Thread.run`.
"""

ExceptHookArgs: _ExceptHookArgs
"""
Declared as `ExceptHookArgs = _ExceptHookArgs`.
"""

class Timer(Thread):
  """
  t = Timer(30.0, f, args=None, kwargs=None) t.start() t.cancel() # stop the timer's action if it's still waiting
  """

  args: Iterable[Any]
  """
  Read `value.args` on a `Timer` instance. The annotated type is `Iterable[Any]`.
  """

  finished: Event
  """
  Read `value.finished` on a `Timer` instance. The annotated type is `Event`.
  """

  function: Callable[..., Any]
  """
  Read `value.function` on a `Timer` instance. The annotated type is `Callable[..., Any]`.
  """

  interval: float
  """
  Read `value.interval` on a `Timer` instance. The annotated type is `float`.
  """

  kwargs: Mapping[str, Any]
  """
  Read `value.kwargs` on a `Timer` instance. The annotated type is `Mapping[str, Any]`.
  """

  def cancel(self) -> None:
    """
    Stop the timer if it hasn't finished yet.
    """
    ...

class Barrier:
  """
  Implements a Barrier.
  """

  parties: int
  """
  The number of threads required to pass the barrier.
  """

  n_waiting: int
  """
  The number of threads currently waiting in the barrier.
  """

  broken: bool
  """
  A boolean that is `True` if the barrier is in the broken state.
  """

  def wait(self, timeout: float | None=None) -> int:
    """
    Wait for the barrier.
    """
    ...

  def reset(self) -> None:
    """
    Reset the barrier to the initial state.
    """
    ...

  def abort(self) -> None:
    """
    Place the barrier into a 'broken' state.
    """
    ...

class BrokenBarrierError(RuntimeError):
  """
  Unspecified run-time error.
  """

def get_native_id() -> int:
  """
  Return the native integral Thread ID of the current thread assigned by the kernel. This is a non-negative integer. Its value may be used to uniquely identify this particular thread system-wide (until the thread terminates, after which the value may be recycled by the OS).
  """
  ...
