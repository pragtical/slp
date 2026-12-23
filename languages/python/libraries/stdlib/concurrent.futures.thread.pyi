"""
Implements ThreadPoolExecutor.
"""

class WorkerContext:
  """
  Represents worker context in `concurrent.futures.thread`. Returned by `interpreter.InterpreterPoolExecutor.prepare_context()` and `thread.ThreadPoolExecutor.prepare_context()`.
  """

  def prepare(self, initializer: Callable[[Unpack[_Ts]], object], initargs: tuple[Unpack[_Ts]]) -> tuple[Callable[[], Self], _ResolveTaskFunc]:
    """
    Prepare using `WorkerContext`. The result is returned as `tuple[Callable[[], Self], _ResolveTaskFunc]`.
    """
    ...

  def prepare(self, initializer: Callable[[], object], initargs: tuple[()]) -> tuple[Callable[[], Self], _ResolveTaskFunc]:
    """
    Prepare using `WorkerContext`. The result is returned as `tuple[Callable[[], Self], _ResolveTaskFunc]`.
    """
    ...

  def initialize(self) -> None:
    """
    Initialize using `WorkerContext`. Use `thread.WorkerContext.initialize` from `concurrent.futures.thread`.
    """
    ...

  def finalize(self) -> None:
    """
    Finalize using `WorkerContext`. Use `thread.WorkerContext.finalize` from `concurrent.futures.thread`.
    """
    ...

  def run(self, task: _Task) -> None:
    """
    Execute the operation configured on `WorkerContext`.
    """
    ...

class BrokenThreadPool(BrokenExecutor):
  """
  Raised when a worker thread in a ThreadPoolExecutor failed initializing.
  """

class ThreadPoolExecutor(Executor):
  """
  Extends `Executor` for thread pool executor. Use `prepare_context` to work with an instance.
  """

  BROKEN: type[BrokenThreadPool]
  """
  Read `value.BROKEN` on a `ThreadPoolExecutor` instance. The annotated type is `type[BrokenThreadPool]`.
  """

  def prepare_context(self, initializer: Callable[[], object], initargs: tuple[()]) -> tuple[Callable[[], WorkerContext], _ResolveTaskFunc]:
    """
    Returns `WorkerContext.prepare(initializer, initargs)`.
    """
    ...

  def prepare_context(self, initializer: Callable[[Unpack[_Ts]], object], initargs: tuple[Unpack[_Ts]]) -> tuple[Callable[[], WorkerContext], _ResolveTaskFunc]:
    """
    Returns `WorkerContext.prepare(initializer, initargs)`.
    """
    ...
