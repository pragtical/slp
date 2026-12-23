"""
Import `asyncio.staggered` to access `staggered_race`.
"""

async def staggered_race(coro_fns: Iterable[Callable[[], Awaitable[Any]]], delay: float | None, *, loop: events.AbstractEventLoop | None=None) -> tuple[Any, int | None, list[Exception | None]]:
  """
  Run coroutines with staggered start times and take the first to finish.
  """
  ...
