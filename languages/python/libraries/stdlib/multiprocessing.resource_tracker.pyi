"""
Import `multiprocessing.resource_tracker` for resource tracker support. Its public interface includes `ResourceTracker` and `main`.
"""

class ResourceTracker:
  """
  Represents resource tracker in `multiprocessing.resource_tracker`. Use `getfd`, `ensure_running`, `register` and `unregister` to work with an instance.
  """

  def getfd(self) -> int | None:
    """
    Getfd using `ResourceTracker`. The result is returned as `int | None`.
    """
    ...

  def ensure_running(self) -> None:
    """
    Make sure that resource tracker process is running.
    """
    ...

  def register(self, name: Sized, rtype: str) -> None:
    """
    Register name of resource with resource tracker.
    """
    ...

  def unregister(self, name: Sized, rtype: str) -> None:
    """
    Unregister name of resource with resource tracker.
    """
    ...

ensure_running: _resource_tracker.ensure_running
"""
Declared as `ensure_running = _resource_tracker.ensure_running`.
"""

register: _resource_tracker.register
"""
Declared as `register = _resource_tracker.register`.
"""

unregister: _resource_tracker.unregister
"""
Declared as `unregister = _resource_tracker.unregister`.
"""

getfd: _resource_tracker.getfd
"""
Declared as `getfd = _resource_tracker.getfd`.
"""

def main(fd: FileDescriptorOrPath) -> None:
  """
  Run resource tracker.
  """
  ...
