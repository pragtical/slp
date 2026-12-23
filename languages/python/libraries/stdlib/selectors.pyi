"""
Selectors module.
"""

EVENT_READ: int
"""
Declared as `EVENT_READ = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

EVENT_WRITE: int
"""
Declared as `EVENT_WRITE = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

class SelectorKey(NamedTuple):
  """
  Object used to associate a file object to its backing file descriptor, selected event mask, and attached data.
  """

  fileobj: FileDescriptorLike
  """
  File object registered.
  """

  fd: FileDescriptor
  """
  Underlying file descriptor.
  """

  events: int
  """
  Events that must be waited for on this file object.
  """

  data: Any
  """
  Optional opaque data associated to this file object: for example, this could be used to store a per-client session ID.
  """

class BaseSelector:
  """
  Selector abstract base class.
  """

  def register(self, fileobj: FileDescriptorLike, events: int, data: Any=None) -> SelectorKey:
    """
    Register a file object.
    """
    ...

  def unregister(self, fileobj: FileDescriptorLike) -> SelectorKey:
    """
    Unregister a file object.
    """
    ...

  def modify(self, fileobj: FileDescriptorLike, events: int, data: Any=None) -> SelectorKey:
    """
    Change a registered file object monitored events or attached data.
    """
    ...

  def select(self, timeout: float | None=None) -> list[tuple[SelectorKey, int]]:
    """
    Perform the actual selection, until some monitored file objects are ready or a timeout expires.
    """
    ...

  def close(self) -> None:
    """
    Close the selector.
    """
    ...

  def get_key(self, fileobj: FileDescriptorLike) -> SelectorKey:
    """
    Return the key associated to a registered file object.
    """
    ...

  def get_map(self) -> Mapping[FileDescriptorLike, SelectorKey]:
    """
    Return a mapping of file objects to selector keys.
    """
    ...

class SelectSelector:
  """
  Select-based selector.
  """

  def select(self, timeout: float | None=None) -> list[tuple[SelectorKey, int]]:
    """
    Perform the actual selection, until some monitored file objects are ready or a timeout expires.
    """
    ...

  def register(self, fileobj: FileDescriptorLike, events: int, data: Any=None) -> SelectorKey:
    """
    Call `obj.register(fileobj, events, data)` on a `SelectSelector` instance. The annotated result is `SelectorKey`.
    """
    ...

  def unregister(self, fileobj: FileDescriptorLike) -> SelectorKey:
    """
    Call `obj.unregister(fileobj)` on a `SelectSelector` instance. The annotated result is `SelectorKey`.
    """
    ...

  def modify(self, fileobj: FileDescriptorLike, events: int, data: Any=None) -> SelectorKey:
    """
    Call `obj.modify(fileobj, events, data)` on a `SelectSelector` instance. The annotated result is `SelectorKey`.
    """
    ...

  def get_map(self) -> Mapping[FileDescriptorLike, SelectorKey]:
    """
    Call `obj.get_map()` on a `SelectSelector` instance. The annotated result is `Mapping[FileDescriptorLike, SelectorKey]`.
    """
    ...

class PollSelector:
  """
  Use `selectors.PollSelector` in annotations or in `isinstance(value, selectors.PollSelector)` for runtime classes.
  """

  def select(self, timeout: float | None=None) -> list[tuple[SelectorKey, int]]:
    """
    Call `obj.select(timeout)` on a `PollSelector` instance. The annotated result is `list[tuple[SelectorKey, int]]`.
    """
    ...

class EpollSelector:
  """
  Use `selectors.EpollSelector` in annotations or in `isinstance(value, selectors.EpollSelector)` for runtime classes.
  """

  def fileno(self) -> int:
    """
    This returns the file descriptor used by the underlying
    """
    ...

  def select(self, timeout: float | None=None) -> list[tuple[SelectorKey, int]]:
    """
    Call `obj.select(timeout)` on a `EpollSelector` instance. The annotated result is `list[tuple[SelectorKey, int]]`.
    """
    ...

class DevpollSelector:
  """
  Use `selectors.DevpollSelector` in annotations or in `isinstance(value, selectors.DevpollSelector)` for runtime classes.
  """

  def fileno(self) -> int:
    """
    This returns the file descriptor used by the underlying
    """
    ...

  def select(self, timeout: float | None=None) -> list[tuple[SelectorKey, int]]:
    """
    Call `obj.select(timeout)` on a `DevpollSelector` instance. The annotated result is `list[tuple[SelectorKey, int]]`.
    """
    ...

class KqueueSelector:
  """
  Use `selectors.KqueueSelector` in annotations or in `isinstance(value, selectors.KqueueSelector)` for runtime classes.
  """

  def fileno(self) -> int:
    """
    This returns the file descriptor used by the underlying
    """
    ...

  def select(self, timeout: float | None=None) -> list[tuple[SelectorKey, int]]:
    """
    Wait until some registered file objects become ready, or the timeout expires.
    """
    ...

  def register(self, fileobj: FileDescriptorLike, events: int, data: Any=None) -> SelectorKey:
    """
    Call `obj.register(fileobj, events, data)` on a `KqueueSelector` instance. The annotated result is `SelectorKey`.
    """
    ...

  def unregister(self, fileobj: FileDescriptorLike) -> SelectorKey:
    """
    Call `obj.unregister(fileobj)` on a `KqueueSelector` instance. The annotated result is `SelectorKey`.
    """
    ...

  def modify(self, fileobj: FileDescriptorLike, events: int, data: Any=None) -> SelectorKey:
    """
    Call `obj.modify(fileobj, events, data)` on a `KqueueSelector` instance. The annotated result is `SelectorKey`.
    """
    ...

  def get_map(self) -> Mapping[FileDescriptorLike, SelectorKey]:
    """
    Call `obj.get_map()` on a `KqueueSelector` instance. The annotated result is `Mapping[FileDescriptorLike, SelectorKey]`.
    """
    ...

class DefaultSelector:
  """
  The default selector class, using the most efficient implementation available on the current platform. This should be the default choice for most users.
  """

  def select(self, timeout: float | None=None) -> list[tuple[SelectorKey, int]]:
    """
    Perform the actual selection, until some monitored file objects are ready or a timeout expires.
    """
    ...

  def fileno(self) -> int:
    """
    This returns the file descriptor used by the underlying `select.epoll` object.
    """
    ...

  def register(self, fileobj: FileDescriptorLike, events: int, data: Any=None) -> SelectorKey:
    """
    Call `obj.register(fileobj, events, data)` on a `DefaultSelector` instance. The annotated result is `SelectorKey`.
    """
    ...

  def unregister(self, fileobj: FileDescriptorLike) -> SelectorKey:
    """
    Call `obj.unregister(fileobj)` on a `DefaultSelector` instance. The annotated result is `SelectorKey`.
    """
    ...

  def modify(self, fileobj: FileDescriptorLike, events: int, data: Any=None) -> SelectorKey:
    """
    Call `obj.modify(fileobj, events, data)` on a `DefaultSelector` instance. The annotated result is `SelectorKey`.
    """
    ...

  def get_map(self) -> Mapping[FileDescriptorLike, SelectorKey]:
    """
    Call `obj.get_map()` on a `DefaultSelector` instance. The annotated result is `Mapping[FileDescriptorLike, SelectorKey]`.
    """
    ...
