"""
Utilities for with-statement contexts. See PEP 343.
"""

class AbstractContextManager(ABC):
  """
  An abstract base class for context managers.
  """

class AbstractAsyncContextManager(ABC):
  """
  An abstract base class for asynchronous context managers.
  """

class ContextDecorator:
  """
  A base class or mixin that enables context managers to work as decorators.
  """

def contextmanager(func: Callable[_P, Generator[_T_co, None, object]]) -> Callable[_P, _GeneratorContextManager[_T_co]]:
  """
  @contextmanager decorator.
  """
  ...

def contextmanager(func: Callable[_P, Iterator[_T_co]]) -> Callable[_P, _GeneratorContextManager[_T_co]]:
  """
  @contextmanager decorator.
  """
  ...

class AsyncContextDecorator:
  """
  A base class or mixin that enables async context managers to work as decorators.
  """

def asynccontextmanager(func: Callable[_P, AsyncGenerator[_T_co]]) -> Callable[_P, _AsyncGeneratorContextManager[_T_co]]:
  """
  @asynccontextmanager decorator.
  """
  ...

def asynccontextmanager(func: Callable[_P, AsyncIterator[_T_co]]) -> Callable[_P, _AsyncGeneratorContextManager[_T_co]]:
  """
  @asynccontextmanager decorator.
  """
  ...

class closing:
  """
  Context to automatically close something at the end of a block.
  """

class aclosing:
  """
  Async context manager for safely finalizing an asynchronously cleaned-up resource such as an async generator, calling its ``aclose()`` method.
  """

class suppress:
  """
  Context manager to suppress specified exceptions
  """

class redirect_stdout:
  """
  Context manager for temporarily redirecting stdout to another file.
  """

class redirect_stderr:
  """
  Context manager for temporarily redirecting stderr to another file.
  """

class ExitStack:
  """
  Context manager for dynamic management of a stack of exit callbacks.
  """

  def close(self) -> None:
    """
    Immediately unwind the context stack.
    """
    ...

class AsyncExitStack:
  """
  Async context manager for dynamic management of a stack of exit callbacks.
  """

  async def enter_async_context(self, cm: AbstractAsyncContextManager[_T, _ExitT_co]) -> _T:
    """Similar to `ExitStack.enter_context` but expects an asynchronous context manager."""
    ...

  def push_async_exit(self, exit: _ACM_EF) -> _ACM_EF:
    """
    Registers a coroutine function with the standard __aexit__ method signature.
    """
    ...

  def push_async_callback(self, callback: Callable[_P, Awaitable[_T]], /, *args: _P.args, **kwds: _P.kwargs) -> Callable[_P, Awaitable[_T]]:
    """
    Registers an arbitrary coroutine function and arguments.
    """
    ...

  async def aclose(self) -> None:
    """Similar to `ExitStack.close` but properly handles awaitables."""
    ...

class nullcontext:
  """
  Context manager that does no additional processing.
  """

  enter_result: _T
  """
  Read `value.enter_result` on a `nullcontext` instance. The annotated type is `_T`.
  """

class chdir:
  """
  Non thread-safe context manager to change the current working directory.
  """

  path: _T_fd_or_any_path
  """
  Read `value.path` on a `chdir` instance. The annotated type is `_T_fd_or_any_path`.
  """
