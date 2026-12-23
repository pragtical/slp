"""
A Future class similar to the one in PEP 3148.
"""

def wrap_future(future: _ConcurrentFuture[_T] | Future[_T], *, loop: AbstractEventLoop | None=None) -> Future[_T]:
  """
  Wrap concurrent.futures.Future object.
  """
  ...

class Future:
  """
  This class is *almost* compatible with concurrent.futures.Future.
  """

  def get_loop(self) -> AbstractEventLoop:
    """
    Return the event loop the Future is bound to.
    """
    ...

  def add_done_callback(self, fn: Callable[[Self], object], /, *, context: Context | None=None) -> None:
    """
    Add a callback to be run when the future becomes done.
    """
    ...

  def cancel(self, msg: Any | None=None) -> bool:
    """
    Cancel the future and schedule callbacks.
    """
    ...

  def cancelled(self) -> bool:
    """
    Return True if the future was cancelled.
    """
    ...

  def done(self) -> bool:
    """
    Return True if the future is done.
    """
    ...

  def result(self) -> _T:
    """
    Return the result this future represents.
    """
    ...

  def exception(self) -> BaseException | None:
    """
    Return the exception that was set on this future.
    """
    ...

  def remove_done_callback(self, fn: Callable[[Self], object], /) -> int:
    """
    Remove all instances of a callback from the "call when done" list.
    """
    ...

  def set_result(self, result: _T, /) -> None:
    """
    Mark the future done and set its result.
    """
    ...

  def set_exception(self, exception: type | BaseException, /) -> None:
    """
    Mark the future done and set an exception.
    """
    ...

def isfuture(obj: object) -> TypeIs[Future[Any]]:
  """
  Call `asyncio.futures.isfuture(obj)`. The annotated result is `TypeIs[Future[Any]]`.
  """
  ...
