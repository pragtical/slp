"""
Implements InterpreterPoolExecutor.
"""

def do_call(results: Queue, func: Callable[..., _R], args: tuple[Any, ...], kwargs: dict[str, Any]) -> _R:
  """
  Perform call for `interpreter`.
  """
  ...

class WorkerContext(ThreadWorkerContext):
  """
  Extends `ThreadWorkerContext` for worker context. Returned by `interpreter.InterpreterPoolExecutor.prepare_context()` and `thread.ThreadPoolExecutor.prepare_context()`.
  """

  interp: Interpreter | None
  """
  Read `value.interp` on a `WorkerContext` instance. Handle `None` before using the value.
  """

  results: Queue | None
  """
  Read `value.results` on a `WorkerContext` instance. Handle `None` before using the value.
  """

  def prepare(self, initializer: Callable[[Unpack[_Ts]], object], initargs: tuple[Unpack[_Ts]]) -> tuple[Callable[[], Self], _TaskFunc]:
    """
    Prepare using `WorkerContext`. The result is returned as `tuple[Callable[[], Self], _TaskFunc]`.
    """
    ...

  def prepare(self, initializer: Callable[[], object], initargs: tuple[()]) -> tuple[Callable[[], Self], _TaskFunc]:
    """
    Prepare using `WorkerContext`. The result is returned as `tuple[Callable[[], Self], _TaskFunc]`.
    """
    ...

  def run(self, task: _Task) -> None:
    """
    Execute the operation configured on `WorkerContext`.
    """
    ...

class BrokenInterpreterPool(BrokenThreadPool):
  """
  Raised when a worker thread in an InterpreterPoolExecutor failed initializing.
  """

class InterpreterPoolExecutor(ThreadPoolExecutor):
  """
  Extends `ThreadPoolExecutor` for interpreter pool executor. Use `prepare_context` to work with an instance.
  """

  BROKEN: type[BrokenInterpreterPool]
  """
  Read `value.BROKEN` on a `InterpreterPoolExecutor` instance. The annotated type is `type[BrokenInterpreterPool]`.
  """

  def prepare_context(self, initializer: Callable[[], object], initargs: tuple[()]) -> tuple[Callable[[], WorkerContext], _TaskFunc]:
    """
    Returns `WorkerContext.prepare(initializer, initargs)`.
    """
    ...

  def prepare_context(self, initializer: Callable[[Unpack[_Ts]], object], initargs: tuple[Unpack[_Ts]]) -> tuple[Callable[[], WorkerContext], _TaskFunc]:
    """
    Returns `WorkerContext.prepare(initializer, initargs)`.
    """
    ...
