"""
Support for tasks, coroutines and the scheduler.
"""

FIRST_COMPLETED: concurrent.futures.FIRST_COMPLETED
"""
Declared as `FIRST_COMPLETED = concurrent.futures.FIRST_COMPLETED`. Use the symbolic name because values can differ between platforms or releases.
"""

FIRST_EXCEPTION: concurrent.futures.FIRST_EXCEPTION
"""
Declared as `FIRST_EXCEPTION = concurrent.futures.FIRST_EXCEPTION`. Use the symbolic name because values can differ between platforms or releases.
"""

ALL_COMPLETED: concurrent.futures.ALL_COMPLETED
"""
Declared as `ALL_COMPLETED = concurrent.futures.ALL_COMPLETED`. Use the symbolic name because values can differ between platforms or releases.
"""

def as_completed(fs: Iterable[_FutureLike[_T]], *, timeout: float | None=None) -> _SyncAndAsyncIterator[_T]:
  """
  Create an iterator of awaitables or their results in completion order.
  """
  ...

def as_completed(fs: Iterable[_FutureLike[_T]], *, timeout: float | None=None) -> Iterator[Future[_T]]:
  """
  Create an iterator of awaitables or their results in completion order.
  """
  ...

def ensure_future(coro_or_future: _FT, *, loop: AbstractEventLoop | None=None) -> _FT:
  """
  Wrap a coroutine or an awaitable in a future.
  """
  ...

def ensure_future(coro_or_future: Awaitable[_T], *, loop: AbstractEventLoop | None=None) -> Task[_T]:
  """
  Wrap a coroutine or an awaitable in a future.
  """
  ...

def gather(coro_or_future1: _FutureLike[_T1], /, *, return_exceptions: Literal[False]=False) -> Future[tuple[_T1]]:
  """
  Return a future aggregating results from the given coroutines/futures.
  """
  ...

def gather(coro_or_future1: _FutureLike[_T1], coro_or_future2: _FutureLike[_T2], /, *, return_exceptions: Literal[False]=False) -> Future[tuple[_T1, _T2]]:
  """
  Return a future aggregating results from the given coroutines/futures.
  """
  ...

def gather(coro_or_future1: _FutureLike[_T1], coro_or_future2: _FutureLike[_T2], coro_or_future3: _FutureLike[_T3], /, *, return_exceptions: Literal[False]=False) -> Future[tuple[_T1, _T2, _T3]]:
  """
  Return a future aggregating results from the given coroutines/futures.
  """
  ...

def gather(coro_or_future1: _FutureLike[_T1], coro_or_future2: _FutureLike[_T2], coro_or_future3: _FutureLike[_T3], coro_or_future4: _FutureLike[_T4], /, *, return_exceptions: Literal[False]=False) -> Future[tuple[_T1, _T2, _T3, _T4]]:
  """
  Return a future aggregating results from the given coroutines/futures.
  """
  ...

def gather(coro_or_future1: _FutureLike[_T1], coro_or_future2: _FutureLike[_T2], coro_or_future3: _FutureLike[_T3], coro_or_future4: _FutureLike[_T4], coro_or_future5: _FutureLike[_T5], /, *, return_exceptions: Literal[False]=False) -> Future[tuple[_T1, _T2, _T3, _T4, _T5]]:
  """
  Return a future aggregating results from the given coroutines/futures.
  """
  ...

def gather(coro_or_future1: _FutureLike[_T1], coro_or_future2: _FutureLike[_T2], coro_or_future3: _FutureLike[_T3], coro_or_future4: _FutureLike[_T4], coro_or_future5: _FutureLike[_T5], coro_or_future6: _FutureLike[_T6], /, *, return_exceptions: Literal[False]=False) -> Future[tuple[_T1, _T2, _T3, _T4, _T5, _T6]]:
  """
  Return a future aggregating results from the given coroutines/futures.
  """
  ...

def gather(*coros_or_futures: _FutureLike[_T], return_exceptions: Literal[False]=False) -> Future[list[_T]]:
  """
  Return a future aggregating results from the given coroutines/futures.
  """
  ...

def gather(coro_or_future1: _FutureLike[_T1], /, *, return_exceptions: bool) -> Future[tuple[_T1 | BaseException]]:
  """
  Return a future aggregating results from the given coroutines/futures.
  """
  ...

def gather(coro_or_future1: _FutureLike[_T1], coro_or_future2: _FutureLike[_T2], /, *, return_exceptions: bool) -> Future[tuple[_T1 | BaseException, _T2 | BaseException]]:
  """
  Return a future aggregating results from the given coroutines/futures.
  """
  ...

def gather(coro_or_future1: _FutureLike[_T1], coro_or_future2: _FutureLike[_T2], coro_or_future3: _FutureLike[_T3], /, *, return_exceptions: bool) -> Future[tuple[_T1 | BaseException, _T2 | BaseException, _T3 | BaseException]]:
  """
  Return a future aggregating results from the given coroutines/futures.
  """
  ...

def gather(coro_or_future1: _FutureLike[_T1], coro_or_future2: _FutureLike[_T2], coro_or_future3: _FutureLike[_T3], coro_or_future4: _FutureLike[_T4], /, *, return_exceptions: bool) -> Future[tuple[_T1 | BaseException, _T2 | BaseException, _T3 | BaseException, _T4 | BaseException]]:
  """
  Return a future aggregating results from the given coroutines/futures.
  """
  ...

def gather(coro_or_future1: _FutureLike[_T1], coro_or_future2: _FutureLike[_T2], coro_or_future3: _FutureLike[_T3], coro_or_future4: _FutureLike[_T4], coro_or_future5: _FutureLike[_T5], /, *, return_exceptions: bool) -> Future[tuple[_T1 | BaseException, _T2 | BaseException, _T3 | BaseException, _T4 | BaseException, _T5 | BaseException]]:
  """
  Return a future aggregating results from the given coroutines/futures.
  """
  ...

def gather(coro_or_future1: _FutureLike[_T1], coro_or_future2: _FutureLike[_T2], coro_or_future3: _FutureLike[_T3], coro_or_future4: _FutureLike[_T4], coro_or_future5: _FutureLike[_T5], coro_or_future6: _FutureLike[_T6], /, *, return_exceptions: bool) -> Future[tuple[_T1 | BaseException, _T2 | BaseException, _T3 | BaseException, _T4 | BaseException, _T5 | BaseException, _T6 | BaseException]]:
  """
  Return a future aggregating results from the given coroutines/futures.
  """
  ...

def gather(*coros_or_futures: _FutureLike[_T], return_exceptions: bool) -> Future[list[_T | BaseException]]:
  """
  Return a future aggregating results from the given coroutines/futures.
  """
  ...

def run_coroutine_threadsafe(coro: Coroutine[Any, Any, _T], loop: AbstractEventLoop) -> concurrent.futures.Future[_T]:
  """
  Submit a coroutine object to a given event loop.
  """
  ...

def shield(arg: _FutureLike[_T]) -> Future[_T]:
  """
  Wait for a future, shielding it from cancellation.
  """
  ...

async def sleep(delay: float) -> None:
  """
  Coroutine that completes after a given time (in seconds).
  """
  ...

async def sleep(delay: float, result: _T) -> _T:
  """
  Coroutine that completes after a given time (in seconds).
  """
  ...

async def wait_for(fut: _FutureLike[_T], timeout: float | None) -> _T:
  """
  Wait for the single Future or coroutine to complete, with timeout.
  """
  ...

async def wait(fs: Iterable[_FT], *, timeout: float | None=None, return_when: str='ALL_COMPLETED') -> tuple[set[_FT], set[_FT]]:
  """
  Wait for the Futures or Tasks given by fs to complete.
  """
  ...

async def wait(fs: Iterable[_FT], *, timeout: float | None=None, return_when: str='ALL_COMPLETED') -> tuple[set[_FT], set[_FT]]:
  """
  Wait for the Futures or Tasks given by fs to complete.
  """
  ...

async def wait(fs: Iterable[Awaitable[_T]], *, timeout: float | None=None, return_when: str='ALL_COMPLETED') -> tuple[set[Task[_T]], set[Task[_T]]]:
  """
  Wait for the Futures or Tasks given by fs to complete.
  """
  ...

def all_tasks(loop: AbstractEventLoop | None=None) -> set[Task[Any]]:
  """
  Return a set of all tasks for the loop.
  """
  ...

def create_task(coro: _CoroutineLike[_T], *, name: str | None=None, context: Context | None=None, eager_start: bool | None=None) -> Task[_T]:
  """
  Schedule the execution of a coroutine object in a spawn task.
  """
  ...

def create_task(coro: _CoroutineLike[_T], *, name: str | None=None, context: Context | None=None) -> Task[_T]:
  """
  Schedule the execution of a coroutine object in a spawn task.
  """
  ...

def create_task(coro: _CoroutineLike[_T], *, name: str | None=None) -> Task[_T]:
  """
  Schedule the execution of a coroutine object in a spawn task.
  """
  ...

def current_task(loop: AbstractEventLoop | None=None) -> Task[Any] | None:
  """
  Return a currently executed task.
  """
  ...

def eager_task_factory(loop: AbstractEventLoop | None, coro: _TaskCompatibleCoro[_T_co], *, name: str | None=None, context: Context | None=None, eager_start: bool=True) -> Task[_T_co]:
  """
  A task factory for eager task execution.
  """
  ...

def eager_task_factory(loop: AbstractEventLoop | None, coro: _TaskCompatibleCoro[_T_co], *, name: str | None=None, context: Context | None=None) -> Task[_T_co]:
  """
  A task factory for eager task execution.
  """
  ...

def create_eager_task_factory(custom_task_constructor: _CustomTaskConstructor[_TaskT_co]) -> _EagerTaskFactoryType[_TaskT_co]:
  """
  Create a function suitable for use as a task factory on an event-loop.
  """
  ...

class Task:
  """
  A coroutine wrapped in a Future.
  """

  def get_coro(self) -> _TaskCompatibleCoro[_T_co] | None:
    """
    Return the coroutine object wrapped by the `Task`.
    """
    ...

  def get_coro(self) -> _TaskCompatibleCoro[_T_co]:
    """
    Return the coroutine object wrapped by the `Task`.
    """
    ...

  def get_name(self) -> str:
    """
    Return the name of the Task.
    """
    ...

  def set_name(self, value: object, /) -> None:
    """
    Set the name of the Task.
    """
    ...

  def get_context(self) -> Context:
    """
    Return the `contextvars.Context` object associated with the task.
    """
    ...

  def get_stack(self, *, limit: int | None=None) -> list[FrameType]:
    """
    Return the list of stack frames for this task's coroutine.
    """
    ...

  def print_stack(self, *, limit: int | None=None, file: TextIO | None=None) -> None:
    """
    Print the stack or traceback for this task's coroutine.
    """
    ...

  def cancelling(self) -> int:
    """
    Return the count of the task's cancellation requests.
    """
    ...

  def uncancel(self) -> int:
    """
    Decrement the task's count of cancellation requests.
    """
    ...
