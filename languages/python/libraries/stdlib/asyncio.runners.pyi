"""
Import `asyncio.runners` for runners support. Its public interface includes `Runner` and `run`.
"""

class Runner:
  """
  A context manager that controls event loop life cycle.
  """

  def close(self) -> None:
    """
    Shutdown and close event loop.
    """
    ...

  def get_loop(self) -> AbstractEventLoop:
    """
    Return embedded event loop.
    """
    ...

  def run(self, coro: Awaitable[_T], *, context: Context | None=None) -> _T:
    """
    Run code in the embedded event loop.
    """
    ...

  def run(self, coro: Coroutine[Any, Any, _T], *, context: Context | None=None) -> _T:
    """
    Run code in the embedded event loop.
    """
    ...

def run(main: Awaitable[_T], *, debug: bool | None=None, loop_factory: Callable[[], AbstractEventLoop] | None=None) -> _T:
  """
  Execute the coroutine and return the result.
  """
  ...

def run(main: Coroutine[Any, Any, _T], *, debug: bool | None=None, loop_factory: Callable[[], AbstractEventLoop] | None=None) -> _T:
  """
  Execute the coroutine and return the result.
  """
  ...

def run(main: Coroutine[Any, Any, _T], *, debug: bool | None=None) -> _T:
  """
  Execute the coroutine and return the result.
  """
  ...
