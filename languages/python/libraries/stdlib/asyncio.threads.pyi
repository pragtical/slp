"""
Import `asyncio.threads` to access `to_thread`.
"""

async def to_thread(func: Callable[_P, _R], /, *args: _P.args, **kwargs: _P.kwargs) -> _R:
  """
  Asynchronously run function *func* in a separate thread.
  """
  ...
