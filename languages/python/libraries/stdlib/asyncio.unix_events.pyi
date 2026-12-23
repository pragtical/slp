"""
Selector event loop for Unix with signal handling.
"""

class AbstractChildWatcher:
  """
  Abstract base class for monitoring child processes.
  """

  def add_child_handler(self, pid: int, callback: Callable[[int, int, Unpack[_Ts]], object], *args: Unpack[_Ts]) -> None:
    """
    Register a new child handler.
    """
    ...

  def remove_child_handler(self, pid: int) -> bool:
    """
    Removes the handler for process 'pid'.
    """
    ...

  def attach_loop(self, loop: events.AbstractEventLoop | None) -> None:
    """
    Attach the watcher to an event loop.
    """
    ...

  def close(self) -> None:
    """
    Close the watcher.
    """
    ...

  def is_active(self) -> bool:
    """
    Return ``True`` if the watcher is active and is used by the event loop.
    """
    ...

class AbstractChildWatcher:
  """
  Abstract base class for monitoring child processes.
  """

  def add_child_handler(self, pid: int, callback: Callable[[int, int, Unpack[_Ts]], object], *args: Unpack[_Ts]) -> None:
    """
    Register a new child handler.
    """
    ...

  def remove_child_handler(self, pid: int) -> bool:
    """
    Removes the handler for process 'pid'.
    """
    ...

  def attach_loop(self, loop: events.AbstractEventLoop | None) -> None:
    """
    Attach the watcher to an event loop.
    """
    ...

  def close(self) -> None:
    """
    Close the watcher.
    """
    ...

  def is_active(self) -> bool:
    """
    Return ``True`` if the watcher is active and is used by the event loop.
    """
    ...

class BaseChildWatcher(AbstractChildWatcher):
  """
  Extends `AbstractChildWatcher` for base child watcher. Use `close`, `is_active` and `attach_loop` to work with an instance.
  """

  def close(self) -> None:
    """
    Close the watcher.
    """
    ...

  def is_active(self) -> bool:
    """
    Return ``True`` if the watcher is active and is used by the event loop.
    """
    ...

  def attach_loop(self, loop: events.AbstractEventLoop | None) -> None:
    """
    Attach the watcher to an event loop.
    """
    ...

class SafeChildWatcher(BaseChildWatcher):
  """
  'Safe' child watcher implementation.
  """

  def add_child_handler(self, pid: int, callback: Callable[[int, int, Unpack[_Ts]], object], *args: Unpack[_Ts]) -> None:
    """
    Register a new child handler.
    """
    ...

  def remove_child_handler(self, pid: int) -> bool:
    """
    Removes the handler for process with PID equal to *pid*.
    """
    ...

class FastChildWatcher(BaseChildWatcher):
  """
  'Fast' child watcher implementation.
  """

  def add_child_handler(self, pid: int, callback: Callable[[int, int, Unpack[_Ts]], object], *args: Unpack[_Ts]) -> None:
    """
    Register a new child handler.
    """
    ...

  def remove_child_handler(self, pid: int) -> bool:
    """
    Removes the handler for process with PID equal to *pid*.
    """
    ...

class BaseChildWatcher(AbstractChildWatcher):
  """
  Extends `AbstractChildWatcher` for base child watcher. Use `close`, `is_active` and `attach_loop` to work with an instance.
  """

  def close(self) -> None:
    """
    Close the watcher.
    """
    ...

  def is_active(self) -> bool:
    """
    Return ``True`` if the watcher is active and is used by the event loop.
    """
    ...

  def attach_loop(self, loop: events.AbstractEventLoop | None) -> None:
    """
    Attach the watcher to an event loop.
    """
    ...

class SafeChildWatcher(BaseChildWatcher):
  """
  'Safe' child watcher implementation.
  """

  def add_child_handler(self, pid: int, callback: Callable[[int, int, Unpack[_Ts]], object], *args: Unpack[_Ts]) -> None:
    """
    Register a new child handler.
    """
    ...

  def remove_child_handler(self, pid: int) -> bool:
    """
    Removes the handler for process with PID equal to *pid*.
    """
    ...

class FastChildWatcher(BaseChildWatcher):
  """
  'Fast' child watcher implementation.
  """

  def add_child_handler(self, pid: int, callback: Callable[[int, int, Unpack[_Ts]], object], *args: Unpack[_Ts]) -> None:
    """
    Register a new child handler.
    """
    ...

  def remove_child_handler(self, pid: int) -> bool:
    """
    Removes the handler for process with PID equal to *pid*.
    """
    ...

SelectorEventLoop: _UnixSelectorEventLoop
"""
Declared as `SelectorEventLoop = _UnixSelectorEventLoop`.
"""

DefaultEventLoopPolicy: _UnixDefaultEventLoopPolicy
"""
Declared as `DefaultEventLoopPolicy = _UnixDefaultEventLoopPolicy`.
"""

EventLoop: SelectorEventLoop
"""
Declared as `EventLoop = SelectorEventLoop`.
"""

class MultiLoopChildWatcher(AbstractChildWatcher):
  """
  A watcher that doesn't require running loop in the main thread.
  """

  def is_active(self) -> bool:
    """
    Return ``True`` if the watcher is active and is used by the event loop.
    """
    ...

  def close(self) -> None:
    """
    Close the watcher.
    """
    ...

  def add_child_handler(self, pid: int, callback: Callable[[int, int, Unpack[_Ts]], object], *args: Unpack[_Ts]) -> None:
    """
    Register a new child handler.
    """
    ...

  def remove_child_handler(self, pid: int) -> bool:
    """
    Removes the handler for process 'pid'.
    """
    ...

  def attach_loop(self, loop: events.AbstractEventLoop | None) -> None:
    """
    Attach the watcher to an event loop.
    """
    ...

class ThreadedChildWatcher(AbstractChildWatcher):
  """
  Threaded child watcher implementation.
  """

  def is_active(self) -> Literal[True]:
    """
    Return ``True`` if the watcher is active and is used by the event loop.
    """
    ...

  def close(self) -> None:
    """
    Close the watcher.
    """
    ...

  def add_child_handler(self, pid: int, callback: Callable[[int, int, Unpack[_Ts]], object], *args: Unpack[_Ts]) -> None:
    """
    Register a new child handler.
    """
    ...

  def remove_child_handler(self, pid: int) -> bool:
    """
    Removes the handler for process 'pid'.
    """
    ...

  def attach_loop(self, loop: events.AbstractEventLoop | None) -> None:
    """
    Attach the watcher to an event loop.
    """
    ...

class PidfdChildWatcher(AbstractChildWatcher):
  """
  Child watcher implementation using Linux's pid file descriptors.
  """

  def is_active(self) -> bool:
    """
    Return ``True`` if the watcher is active and is used by the event loop.
    """
    ...

  def close(self) -> None:
    """
    Close the watcher.
    """
    ...

  def attach_loop(self, loop: events.AbstractEventLoop | None) -> None:
    """
    Attach the watcher to an event loop.
    """
    ...

  def add_child_handler(self, pid: int, callback: Callable[[int, int, Unpack[_Ts]], object], *args: Unpack[_Ts]) -> None:
    """
    Register a new child handler.
    """
    ...

  def remove_child_handler(self, pid: int) -> bool:
    """
    Removes the handler for process 'pid'.
    """
    ...

class MultiLoopChildWatcher(AbstractChildWatcher):
  """
  A watcher that doesn't require running loop in the main thread.
  """

  def is_active(self) -> bool:
    """
    Return ``True`` if the watcher is active and is used by the event loop.
    """
    ...

  def close(self) -> None:
    """
    Close the watcher.
    """
    ...

  def add_child_handler(self, pid: int, callback: Callable[[int, int, Unpack[_Ts]], object], *args: Unpack[_Ts]) -> None:
    """
    Register a new child handler.
    """
    ...

  def remove_child_handler(self, pid: int) -> bool:
    """
    Removes the handler for process 'pid'.
    """
    ...

  def attach_loop(self, loop: events.AbstractEventLoop | None) -> None:
    """
    Attach the watcher to an event loop.
    """
    ...

class ThreadedChildWatcher(AbstractChildWatcher):
  """
  Threaded child watcher implementation.
  """

  def is_active(self) -> Literal[True]:
    """
    Return ``True`` if the watcher is active and is used by the event loop.
    """
    ...

  def close(self) -> None:
    """
    Close the watcher.
    """
    ...

  def add_child_handler(self, pid: int, callback: Callable[[int, int, Unpack[_Ts]], object], *args: Unpack[_Ts]) -> None:
    """
    Register a new child handler.
    """
    ...

  def remove_child_handler(self, pid: int) -> bool:
    """
    Removes the handler for process 'pid'.
    """
    ...

  def attach_loop(self, loop: events.AbstractEventLoop | None) -> None:
    """
    Attach the watcher to an event loop.
    """
    ...

class PidfdChildWatcher(AbstractChildWatcher):
  """
  Child watcher implementation using Linux's pid file descriptors.
  """

  def is_active(self) -> bool:
    """
    Return ``True`` if the watcher is active and is used by the event loop.
    """
    ...

  def close(self) -> None:
    """
    Close the watcher.
    """
    ...

  def attach_loop(self, loop: events.AbstractEventLoop | None) -> None:
    """
    Attach the watcher to an event loop.
    """
    ...

  def add_child_handler(self, pid: int, callback: Callable[[int, int, Unpack[_Ts]], object], *args: Unpack[_Ts]) -> None:
    """
    Register a new child handler.
    """
    ...

  def remove_child_handler(self, pid: int) -> bool:
    """
    Removes the handler for process 'pid'.
    """
    ...
