"""
Import `asyncio.taskgroups` for taskgroups support. Its public interface includes `TaskGroup`.
"""

class TaskGroup:
  """
  Asynchronous context manager for managing groups of tasks.
  """

  def create_task(self, coro: _CoroutineLike[_T], *, name: str | None=None, context: Context | None=None, eager_start: bool | None=None) -> Task[_T]:
    """
    Create a new task in this group and return it.
    """
    ...

  def create_task(self, coro: _CoroutineLike[_T], *, name: str | None=None, context: Context | None=None) -> Task[_T]:
    """
    Create a new task in this group and return it.
    """
    ...

  def cancel(self) -> None:
    """
    Cancel the callback. If the callback has already been canceled or executed, this method has no effect.
    """
    ...
