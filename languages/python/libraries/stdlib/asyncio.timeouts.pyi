"""
Import `asyncio.timeouts` for timeouts support. Its public interface includes `Timeout`, `timeout` and `timeout_at`.
"""

class Timeout:
  """
  Asynchronous context manager for cancelling overdue coroutines.
  """

  def when(self) -> float | None:
    """
    Return the current deadline.
    """
    ...

  def reschedule(self, when: float | None) -> None:
    """
    Reschedule the timeout.
    """
    ...

  def expired(self) -> bool:
    """
    Is timeout expired during execution?
    """
    ...

def timeout(delay: float | None) -> Timeout:
  """
  Timeout async context manager.
  """
  ...

def timeout_at(when: float | None) -> Timeout:
  """
  Schedule the timeout at absolute time.
  """
  ...
