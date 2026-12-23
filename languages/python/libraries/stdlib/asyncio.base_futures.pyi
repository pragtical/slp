"""
Import `asyncio.base_futures` for base futures support. Its public interface includes `isfuture`.
"""

def isfuture(obj: object) -> TypeIs[Future[Any]]:
  """
  Check for a Future.
  """
  ...
