"""
Import `multiprocessing.resource_sharer` for resource sharer support. Its public interface includes `DupSocket`, `DupFd` and `stop`.
"""

class DupSocket:
  """
  Represents dup socket in `multiprocessing.resource_sharer`. Use `detach` to work with an instance.
  """

  def detach(self) -> socket:
    """
    Detach using `DupSocket`. The result is returned as `socket`.
    """
    ...

class DupFd:
  """
  Wrapper for fd which can be used at any time.
  """

  def detach(self) -> int:
    """
    Get the fd. This should only be called once.
    """
    ...

def stop(timeout: float | None=None) -> None:
  """
  Stop the background thread and clear registered resources.
  """
  ...
