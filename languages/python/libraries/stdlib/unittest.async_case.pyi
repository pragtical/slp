"""
Import `unittest.async_case` for async case support. Its public interface includes `IsolatedAsyncioTestCase`.
"""

class IsolatedAsyncioTestCase(TestCase):
  """
  Extends `TestCase` for isolated asyncio test case. Use `addAsyncCleanup` to work with an instance.
  """

  loop_factory: Callable[[], AbstractEventLoop] | None
  """
  Declared as `loop_factory = None`.
  """

  async def asyncSetUp(self) -> None:
    """Method called to prepare the test fixture. This is called after `TestCase.setUp`. This is called immediately before calling the test method; other than"""
    ...

  async def asyncTearDown(self) -> None:
    """Method called immediately after the test method has been called and the result recorded.  This is called before `TestCase.tearDown`. This is called even if the test method raised an exception, so the implementation in subclasses may need to be particularly careful about checking internal state.  Any exception, other than"""
    ...

  def addAsyncCleanup(self, func: Callable[_P, Awaitable[object]], /, *args: _P.args, **kwargs: _P.kwargs) -> None:
    """
    Delegates to `self.addCleanup(*(func, *args), **kwargs)`.
    """
    ...

  async def enterAsyncContext(self, cm: AbstractAsyncContextManager[_T]) -> _T:
    """Enters the supplied asynchronous context manager."""
    ...
