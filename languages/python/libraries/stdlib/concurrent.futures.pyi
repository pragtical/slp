"""
Execute computations concurrently using threads or processes.
"""

ALL_COMPLETED: str
"""
Declared as `ALL_COMPLETED = 'ALL_COMPLETED'`. Use the symbolic name because values can differ between platforms or releases.
"""

FIRST_COMPLETED: str
"""
Declared as `FIRST_COMPLETED = 'FIRST_COMPLETED'`. Use the symbolic name because values can differ between platforms or releases.
"""

FIRST_EXCEPTION: str
"""
Declared as `FIRST_EXCEPTION = 'FIRST_EXCEPTION'`. Use the symbolic name because values can differ between platforms or releases.
"""

class BrokenExecutor(RuntimeError):
  """
  Derived from `RuntimeError`, this exception class is raised when an executor is broken for some reason, and cannot be used to submit or execute new tasks.
  """

class CancelledError(Error):
  """
  Raised when a future is cancelled.
  """

class Executor:
  """
  An abstract class that provides methods to execute calls asynchronously.  It should not be used directly, but through its concrete subclasses.
  """

  def submit(self, fn: Callable[_P, _T], /, *args: _P.args, **kwargs: _P.kwargs) -> Future[_T]:
    """
    Call `obj.submit(fn)` on a `Executor` instance. The annotated result is `Future[_T]`.
    """
    ...

  def map(self, fn: Callable[..., _T], *iterables: Iterable[Any], timeout: float | None=None, chunksize: int=1, buffersize: int | None=None) -> Iterator[_T]:
    """
    Call `obj.map(fn, timeout, chunksize, buffersize)` on a `Executor` instance. The annotated result is `Iterator[_T]`.
    """
    ...

  def map(self, fn: Callable[..., _T], *iterables: Iterable[Any], timeout: float | None=None, chunksize: int=1) -> Iterator[_T]:
    """
    Call `obj.map(fn, timeout, chunksize)` on a `Executor` instance. The annotated result is `Iterator[_T]`.
    """
    ...

  def shutdown(self, wait: bool=True, *, cancel_futures: bool=False) -> None:
    """
    Signal the executor that it should free any resources that it is using when the currently pending futures are done executing.  Calls to
    """
    ...

class Future:
  """
  Encapsulates the asynchronous execution of a callable.  `Future` instances are created by `Executor.submit` and should not be created directly except for testing.
  """

  def cancel(self) -> bool:
    """
    Attempt to cancel the call.  If the call is currently being executed or finished running and cannot be cancelled then the method will return `False`, otherwise the call will be cancelled and the method will return `True`.
    """
    ...

  def cancelled(self) -> bool:
    """
    Return `True` if the call was successfully cancelled.
    """
    ...

  def running(self) -> bool:
    """
    Return `True` if the call is currently being executed and cannot be cancelled.
    """
    ...

  def done(self) -> bool:
    """
    Return `True` if the call was successfully cancelled or finished running.
    """
    ...

  def add_done_callback(self, fn: Callable[[Future[_T]], object]) -> None:
    """
    Attaches the callable *fn* to the future.  *fn* will be called, with the future as its only argument, when the future is cancelled or finishes running.
    """
    ...

  def result(self, timeout: float | None=None) -> _T:
    """
    Return the value returned by the call. If the call hasn't yet completed then this method will wait up to *timeout* seconds.  If the call hasn't completed in *timeout* seconds, then a
    """
    ...

  def set_running_or_notify_cancel(self) -> bool:
    """
    This method should only be called by `Executor` implementations before executing the work associated with the `Future` and by unit tests.
    """
    ...

  def set_result(self, result: _T) -> None:
    """
    Sets the result of the work associated with the `Future` to *result*.
    """
    ...

  def exception(self, timeout: float | None=None) -> BaseException | None:
    """
    Return the exception raised by the call.  If the call hasn't yet completed then this method will wait up to *timeout* seconds.  If the call hasn't completed in *timeout* seconds, then a
    """
    ...

  def set_exception(self, exception: BaseException | None) -> None:
    """
    Sets the result of the work associated with the `Future` to the
    """
    ...

class InvalidStateError(Error):
  """
  Raised when an operation is performed on a future that is not allowed in the current state.
  """

class TimeoutError(Error):
  """
  A deprecated alias of `TimeoutError`, raised when a future operation exceeds the given timeout.
  """

def as_completed(fs: Iterable[_AsCompletedFuture[_T]], timeout: float | None=None) -> Iterator[Future[_T]]:
  """
  Returns an iterator over the `Future` instances (possibly created by different `Executor` instances) given by *fs* that yields futures as they complete (finished or cancelled futures). Any futures given by *fs* that are duplicated will be returned once. Any futures that completed before
  """
  ...

def wait(fs: Iterable[Future[_T]], timeout: float | None=None, return_when: str='ALL_COMPLETED') -> DoneAndNotDoneFutures[_T]:
  """
  Wait for the `Future` instances (possibly created by different
  """
  ...

class ProcessPoolExecutor(Executor):
  """
  An `Executor` subclass that executes calls asynchronously using a pool of at most *max_workers* processes.  If *max_workers* is `None` or not given, it will default to `os.process_cpu_count`. If *max_workers* is less than or equal to `0`, then a `ValueError` will be raised. On Windows, *max_workers* must be less than or equal to `61`. If it is not then `ValueError` will be raised. If *max_workers* is `None`, then the default chosen will be at most `61`, even if more processors are available.
  """

  def kill_workers(self) -> None:
    """
    Attempt to kill all living worker processes immediately by calling
    """
    ...

  def terminate_workers(self) -> None:
    """
    Attempt to terminate all living worker processes immediately by calling
    """
    ...

class ThreadPoolExecutor(Executor):
  """
  An `Executor` subclass that uses a pool of at most *max_workers* threads to execute calls asynchronously.
  """

  BROKEN: type[BrokenThreadPool]
  """
  Read `value.BROKEN` on a `ThreadPoolExecutor` instance. The annotated type is `type[BrokenThreadPool]`.
  """

  def prepare_context(self, initializer: Callable[[], object], initargs: tuple[()]) -> tuple[Callable[[], WorkerContext], _ResolveTaskFunc]:
    """
    Setting up the necessary context for creating worker instances in a pool-based executor (for example, in a concurrent environment like threads or interpreters).
    """
    ...

  def prepare_context(self, initializer: Callable[[Unpack[_Ts]], object], initargs: tuple[Unpack[_Ts]]) -> tuple[Callable[[], WorkerContext], _ResolveTaskFunc]:
    """
    Setting up the necessary context for creating worker instances in a pool-based executor (for example, in a concurrent environment like threads or interpreters).
    """
    ...

class InterpreterPoolExecutor(ThreadPoolExecutor):
  """
  A ThreadPoolExecutor` subclass that executes calls asynchronously using a pool of at most *max_workers* threads.  Each thread runs tasks in its own interpreter.  The worker interpreters are isolated from each other, which means each has its own runtime state and that they can't share any mutable objects or other data.  Each interpreter has its own :term:`Global Interpreter Lock, which means code run with this executor has true multi-core parallelism.
  """

  BROKEN: type[BrokenInterpreterPool]
  """
  Read `value.BROKEN` on a `InterpreterPoolExecutor` instance. The annotated type is `type[BrokenInterpreterPool]`.
  """

  def prepare_context(self, initializer: Callable[[], object], initargs: tuple[()]) -> tuple[Callable[[], WorkerContext], _TaskFunc]:
    """
    Call `obj.prepare_context(initializer, initargs)` on a `InterpreterPoolExecutor` instance. The annotated result is `tuple[Callable[[], WorkerContext], _TaskFunc]`.
    """
    ...

  def prepare_context(self, initializer: Callable[[Unpack[_Ts]], object], initargs: tuple[Unpack[_Ts]]) -> tuple[Callable[[], WorkerContext], _TaskFunc]:
    """
    Call `obj.prepare_context(initializer, initargs)` on a `InterpreterPoolExecutor` instance. The annotated result is `tuple[Callable[[], WorkerContext], _TaskFunc]`.
    """
    ...
