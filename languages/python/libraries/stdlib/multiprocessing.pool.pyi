"""
Import `multiprocessing.pool` for pool support. Its public interface includes `ApplyResult`, `MapResult`, `IMapIterator` and `IMapUnorderedIterator`.
"""

class ApplyResult:
  """
  Represents apply result in `multiprocessing.pool`. Use `get`, `wait`, `ready` and `successful` to work with an instance.
  """

  def get(self, timeout: float | None=None) -> _T:
    """
    Retrieve the current value from `ApplyResult`.
    """
    ...

  def wait(self, timeout: float | None=None) -> None:
    """
    Delegates to `self._event.wait(timeout)`.
    """
    ...

  def ready(self) -> bool:
    """
    Returns `self._event.is_set()`.
    """
    ...

  def successful(self) -> bool:
    """
    Return whether the call completed without raising an exception. Will raise `ValueError` if the result is not ready.
    """
    ...

AsyncResult: ApplyResult
"""
Declared as `AsyncResult = ApplyResult`.
"""

class MapResult:
  """
  Represents map result in `multiprocessing.pool`. Returned by `pool.Pool.map_async()`.
  """

class IMapIterator:
  """
  Represents i map iterator in `multiprocessing.pool`. Returned by `pool.Pool.imap()` and `pool.Pool.imap_unordered()`.
  """

  def next(self, timeout: float | None=None) -> _T:
    """
    Next for `IMapIterator`. For a `IMapIterator` instance, call `obj.next(timeout)`.
    """
    ...

class IMapUnorderedIterator:
  """
  Represents i map unordered iterator in `multiprocessing.pool`. Refer to it as `multiprocessing.pool.IMapUnorderedIterator` in annotations and type checks.
  """

class Pool:
  """
  Class which supports an async version of applying functions to arguments.
  """

  def Process(self, ctx: DefaultContext, *args: Any, **kwds: Any) -> Process:
    """
    Returns `ctx.Process(*args, **kwds)`.
    """
    ...

  def apply(self, func: Callable[..., _T], args: Iterable[Any]=(), kwds: Mapping[str, Any]={}) -> _T:
    """
    Equivalent of `func(*args, **kwds)`. Pool must be running.
    """
    ...

  def apply_async(self, func: Callable[..., _T], args: Iterable[Any]=(), kwds: Mapping[str, Any]={}, callback: Callable[[_T], object] | None=None, error_callback: Callable[[BaseException], object] | None=None) -> AsyncResult[_T]:
    """
    Asynchronous version of `apply()` method.
    """
    ...

  def map(self, func: Callable[[_S], _T], iterable: Iterable[_S], chunksize: int | None=None) -> list[_T]:
    """
    Apply `func` to each element in `iterable`, collecting the results in a list that is returned.
    """
    ...

  def map_async(self, func: Callable[[_S], _T], iterable: Iterable[_S], chunksize: int | None=None, callback: Callable[[list[_T]], object] | None=None, error_callback: Callable[[BaseException], object] | None=None) -> MapResult[_T]:
    """
    Asynchronous version of `map()` method.
    """
    ...

  def imap(self, func: Callable[[_S], _T], iterable: Iterable[_S], chunksize: int | None=1) -> IMapIterator[_T]:
    """
    Equivalent of `map()` -- can be MUCH slower than `Pool.map()`.
    """
    ...

  def imap_unordered(self, func: Callable[[_S], _T], iterable: Iterable[_S], chunksize: int | None=1) -> IMapIterator[_T]:
    """
    Like `imap()` method but ordering of results is arbitrary.
    """
    ...

  def starmap(self, func: Callable[..., _T], iterable: Iterable[Iterable[Any]], chunksize: int | None=None) -> list[_T]:
    """
    Like `map()` method but the elements of the `iterable` are expected to be iterables as well and will be unpacked as arguments. Hence `func` and (a, b) becomes func(a, b).
    """
    ...

  def starmap_async(self, func: Callable[..., _T], iterable: Iterable[Iterable[Any]], chunksize: int | None=None, callback: Callable[[list[_T]], object] | None=None, error_callback: Callable[[BaseException], object] | None=None) -> AsyncResult[list[_T]]:
    """
    Asynchronous version of `starmap()` method.
    """
    ...

  def close(self) -> None:
    """
    Prevents any more tasks from being submitted to the pool.  Once all the tasks have been completed the worker processes will exit.
    """
    ...

  def terminate(self) -> None:
    """
    Stops the worker processes immediately without completing outstanding work.  When the pool object is garbage collected `terminate` will be called immediately.
    """
    ...

  def join(self) -> None:
    """
    Wait for the worker processes to exit.  One must call `close` or
    """
    ...

class ThreadPool(Pool):
  """
  A thread pool object which controls a pool of worker threads to which jobs can be submitted.  `ThreadPool` instances are fully interface compatible with `Pool` instances, and their resources must also be properly managed, either by using the pool as a context manager or by calling `multiprocessing.pool.Pool.close` and
  """

INIT: str
"""
Declared as `INIT = 'INIT'`. Use the symbolic name because values can differ between platforms or releases.
"""

RUN: str
"""
Declared as `RUN = 'RUN'`. Use the symbolic name because values can differ between platforms or releases.
"""

CLOSE: str
"""
Declared as `CLOSE = 'CLOSE'`. Use the symbolic name because values can differ between platforms or releases.
"""

TERMINATE: str
"""
Declared as `TERMINATE = 'TERMINATE'`. Use the symbolic name because values can differ between platforms or releases.
"""
