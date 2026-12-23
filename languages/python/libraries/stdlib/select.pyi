"""
This module supports asynchronous I/O on multiple file descriptors.
"""

PIPE_BUF: int
"""
The minimum number of bytes which can be written without blocking to a pipe when the pipe has been reported as ready for writing by `select.select`,
"""

POLLERR: int
"""
Reference `select.POLLERR` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'POLLERR')` on other platforms.
"""

POLLHUP: int
"""
Reference `select.POLLHUP` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'POLLHUP')` on other platforms.
"""

POLLIN: int
"""
Reference `select.POLLIN` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'POLLIN')` on other platforms.
"""

POLLMSG: int
"""
Reference `select.POLLMSG` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'POLLMSG')` on other platforms.
"""

POLLNVAL: int
"""
Reference `select.POLLNVAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'POLLNVAL')` on other platforms.
"""

POLLOUT: int
"""
Reference `select.POLLOUT` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'POLLOUT')` on other platforms.
"""

POLLPRI: int
"""
Reference `select.POLLPRI` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'POLLPRI')` on other platforms.
"""

POLLRDBAND: int
"""
Reference `select.POLLRDBAND` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'POLLRDBAND')` on other platforms.
"""

POLLRDHUP: int
"""
Reference `select.POLLRDHUP` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'POLLRDHUP')` on other platforms.
"""

POLLRDNORM: int
"""
Reference `select.POLLRDNORM` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'POLLRDNORM')` on other platforms.
"""

POLLWRBAND: int
"""
Reference `select.POLLWRBAND` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'POLLWRBAND')` on other platforms.
"""

POLLWRNORM: int
"""
Reference `select.POLLWRNORM` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'POLLWRNORM')` on other platforms.
"""

class poll:
  """
  Returns a polling object.
  """

  def register(self, fd: FileDescriptorLike, eventmask: int=7, /) -> None:
    """
    Register a file descriptor with the polling object.  Future calls to the
    """
    ...

  def modify(self, fd: FileDescriptorLike, eventmask: int, /) -> None:
    """
    Modifies an already registered fd. This has the same effect as `register(fd, eventmask)`.  Attempting to modify a file descriptor that was never registered causes an `OSError` exception with errno
    """
    ...

  def unregister(self, fd: FileDescriptorLike, /) -> None:
    """
    Remove a file descriptor being tracked by a polling object.  Just like the
    """
    ...

  def poll(self, timeout: float | None=None, /) -> list[tuple[int, int]]:
    """
    Polls the set of registered file descriptors, and returns a possibly empty list containing `(fd, event)` 2-tuples for the descriptors that have events or errors to report. *fd* is the file descriptor, and *event* is a bitmask with bits set for the reported events for that descriptor --- `POLLIN` for waiting input, `POLLOUT` to indicate that the descriptor can be written to, and so forth. An empty list indicates that the call timed out and no file descriptors had any events to report.
    """
    ...

def select(rlist: Iterable[_R], wlist: Iterable[_W], xlist: Iterable[_X], timeout: float | None=None, /) -> tuple[list[_R], list[_W], list[_X]]:
  """
  Wait until one or more file descriptors are ready for some kind of I/O.
  """
  ...

error: OSError
"""
Declared as `error = OSError`.
"""

class kevent:
  """
  Returns a kernel event object; see section
  """

  data: Any
  """
  Filter-specific data.
  """

  fflags: int
  """
  Filter-specific flags.
  """

  filter: int
  """
  Name of the kernel filter.
  """

  flags: int
  """
  Read `value.flags` on a `kevent` instance. The annotated type is `int`.
  """

  ident: int
  """
  Value used to identify the event. The interpretation depends on the filter but it's usually the file descriptor. In the constructor ident can either be an int or an object with a `io.IOBase.fileno` method. kevent stores the integer internally.
  """

  udata: Any
  """
  User-defined value.
  """

class kqueue:
  """
  Returns a kernel queue object; see section
  """

  closed: bool
  """
  `True` if the kqueue object is closed.
  """

  def close(self) -> None:
    """
    Close the control file descriptor of the kqueue object.
    """
    ...

  def control(self, changelist: Iterable[kevent] | None, maxevents: int, timeout: float | None=None, /) -> list[kevent]:
    """
    Low level interface to kevent
    """
    ...

  def fileno(self) -> int:
    """
    Return the file descriptor number of the control fd.
    """
    ...

  def fromfd(self, fd: FileDescriptorLike, /) -> kqueue:
    """
    Create a kqueue object from a given file descriptor.
    """
    ...

KQ_EV_ADD: int
"""
Reference `select.KQ_EV_ADD` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'KQ_EV_ADD')` on other platforms.
"""

KQ_EV_CLEAR: int
"""
Reference `select.KQ_EV_CLEAR` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'KQ_EV_CLEAR')` on other platforms.
"""

KQ_EV_DELETE: int
"""
Reference `select.KQ_EV_DELETE` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'KQ_EV_DELETE')` on other platforms.
"""

KQ_EV_DISABLE: int
"""
Reference `select.KQ_EV_DISABLE` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'KQ_EV_DISABLE')` on other platforms.
"""

KQ_EV_ENABLE: int
"""
Reference `select.KQ_EV_ENABLE` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'KQ_EV_ENABLE')` on other platforms.
"""

KQ_EV_EOF: int
"""
Reference `select.KQ_EV_EOF` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'KQ_EV_EOF')` on other platforms.
"""

KQ_EV_ERROR: int
"""
Reference `select.KQ_EV_ERROR` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'KQ_EV_ERROR')` on other platforms.
"""

KQ_EV_FLAG1: int
"""
Reference `select.KQ_EV_FLAG1` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'KQ_EV_FLAG1')` on other platforms.
"""

KQ_EV_ONESHOT: int
"""
Reference `select.KQ_EV_ONESHOT` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'KQ_EV_ONESHOT')` on other platforms.
"""

KQ_EV_SYSFLAGS: int
"""
Reference `select.KQ_EV_SYSFLAGS` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'KQ_EV_SYSFLAGS')` on other platforms.
"""

KQ_FILTER_AIO: int
"""
Reference `select.KQ_FILTER_AIO` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'KQ_FILTER_AIO')` on other platforms.
"""

KQ_FILTER_NETDEV: int
"""
Reference `select.KQ_FILTER_NETDEV` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'KQ_FILTER_NETDEV')` on other platforms.
"""

KQ_FILTER_PROC: int
"""
Reference `select.KQ_FILTER_PROC` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'KQ_FILTER_PROC')` on other platforms.
"""

KQ_FILTER_READ: int
"""
Reference `select.KQ_FILTER_READ` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'KQ_FILTER_READ')` on other platforms.
"""

KQ_FILTER_SIGNAL: int
"""
Reference `select.KQ_FILTER_SIGNAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'KQ_FILTER_SIGNAL')` on other platforms.
"""

KQ_FILTER_TIMER: int
"""
Reference `select.KQ_FILTER_TIMER` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'KQ_FILTER_TIMER')` on other platforms.
"""

KQ_FILTER_VNODE: int
"""
Reference `select.KQ_FILTER_VNODE` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'KQ_FILTER_VNODE')` on other platforms.
"""

KQ_FILTER_WRITE: int
"""
Reference `select.KQ_FILTER_WRITE` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'KQ_FILTER_WRITE')` on other platforms.
"""

KQ_NOTE_ATTRIB: int
"""
Reference `select.KQ_NOTE_ATTRIB` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'KQ_NOTE_ATTRIB')` on other platforms.
"""

KQ_NOTE_CHILD: int
"""
Reference `select.KQ_NOTE_CHILD` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'KQ_NOTE_CHILD')` on other platforms.
"""

KQ_NOTE_DELETE: int
"""
Reference `select.KQ_NOTE_DELETE` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'KQ_NOTE_DELETE')` on other platforms.
"""

KQ_NOTE_EXEC: int
"""
Reference `select.KQ_NOTE_EXEC` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'KQ_NOTE_EXEC')` on other platforms.
"""

KQ_NOTE_EXIT: int
"""
Reference `select.KQ_NOTE_EXIT` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'KQ_NOTE_EXIT')` on other platforms.
"""

KQ_NOTE_EXTEND: int
"""
Reference `select.KQ_NOTE_EXTEND` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'KQ_NOTE_EXTEND')` on other platforms.
"""

KQ_NOTE_FORK: int
"""
Reference `select.KQ_NOTE_FORK` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'KQ_NOTE_FORK')` on other platforms.
"""

KQ_NOTE_LINK: int
"""
Reference `select.KQ_NOTE_LINK` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'KQ_NOTE_LINK')` on other platforms.
"""

KQ_NOTE_LINKDOWN: int
"""
Reference `select.KQ_NOTE_LINKDOWN` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'KQ_NOTE_LINKDOWN')` on other platforms.
"""

KQ_NOTE_LINKINV: int
"""
Reference `select.KQ_NOTE_LINKINV` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'KQ_NOTE_LINKINV')` on other platforms.
"""

KQ_NOTE_LINKUP: int
"""
Reference `select.KQ_NOTE_LINKUP` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'KQ_NOTE_LINKUP')` on other platforms.
"""

KQ_NOTE_LOWAT: int
"""
Reference `select.KQ_NOTE_LOWAT` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'KQ_NOTE_LOWAT')` on other platforms.
"""

KQ_NOTE_PCTRLMASK: int
"""
Reference `select.KQ_NOTE_PCTRLMASK` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'KQ_NOTE_PCTRLMASK')` on other platforms.
"""

KQ_NOTE_PDATAMASK: int
"""
Reference `select.KQ_NOTE_PDATAMASK` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'KQ_NOTE_PDATAMASK')` on other platforms.
"""

KQ_NOTE_RENAME: int
"""
Reference `select.KQ_NOTE_RENAME` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'KQ_NOTE_RENAME')` on other platforms.
"""

KQ_NOTE_REVOKE: int
"""
Reference `select.KQ_NOTE_REVOKE` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'KQ_NOTE_REVOKE')` on other platforms.
"""

KQ_NOTE_TRACK: int
"""
Reference `select.KQ_NOTE_TRACK` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'KQ_NOTE_TRACK')` on other platforms.
"""

KQ_NOTE_TRACKERR: int
"""
Reference `select.KQ_NOTE_TRACKERR` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'KQ_NOTE_TRACKERR')` on other platforms.
"""

KQ_NOTE_WRITE: int
"""
Reference `select.KQ_NOTE_WRITE` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'KQ_NOTE_WRITE')` on other platforms.
"""

class epoll:
  """
  Returns an epolling object
  """

  def close(self) -> None:
    """
    Close the epoll control file descriptor.
    """
    ...

  closed: bool
  """
  `True` if the epoll object is closed.
  """

  def fileno(self) -> int:
    """
    Return the epoll control file descriptor.
    """
    ...

  def register(self, fd: FileDescriptorLike, eventmask: int=...) -> None:
    """
    Registers a new fd or raises an OSError if the fd is already registered.
    """
    ...

  def modify(self, fd: FileDescriptorLike, eventmask: int) -> None:
    """
    Modify event mask for a registered file descriptor.
    """
    ...

  def unregister(self, fd: FileDescriptorLike) -> None:
    """
    Remove a registered file descriptor from the epoll object.
    """
    ...

  def poll(self, timeout: float | None=None, maxevents: int=-1) -> list[tuple[int, int]]:
    """
    Wait for events on the epoll file descriptor.
    """
    ...

  def fromfd(self, fd: FileDescriptorLike, /) -> epoll:
    """
    Create an epoll object from a given control fd.
    """
    ...

EPOLLERR: int
"""
Reference `select.EPOLLERR` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'EPOLLERR')` on other platforms.
"""

EPOLLEXCLUSIVE: int
"""
Reference `select.EPOLLEXCLUSIVE` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'EPOLLEXCLUSIVE')` on other platforms.
"""

EPOLLET: int
"""
Reference `select.EPOLLET` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'EPOLLET')` on other platforms.
"""

EPOLLHUP: int
"""
Reference `select.EPOLLHUP` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'EPOLLHUP')` on other platforms.
"""

EPOLLIN: int
"""
Reference `select.EPOLLIN` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'EPOLLIN')` on other platforms.
"""

EPOLLMSG: int
"""
Reference `select.EPOLLMSG` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'EPOLLMSG')` on other platforms.
"""

EPOLLONESHOT: int
"""
Reference `select.EPOLLONESHOT` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'EPOLLONESHOT')` on other platforms.
"""

EPOLLOUT: int
"""
Reference `select.EPOLLOUT` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'EPOLLOUT')` on other platforms.
"""

EPOLLPRI: int
"""
Reference `select.EPOLLPRI` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'EPOLLPRI')` on other platforms.
"""

EPOLLRDBAND: int
"""
Reference `select.EPOLLRDBAND` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'EPOLLRDBAND')` on other platforms.
"""

EPOLLRDHUP: int
"""
Reference `select.EPOLLRDHUP` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'EPOLLRDHUP')` on other platforms.
"""

EPOLLRDNORM: int
"""
Reference `select.EPOLLRDNORM` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'EPOLLRDNORM')` on other platforms.
"""

EPOLLWRBAND: int
"""
Reference `select.EPOLLWRBAND` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'EPOLLWRBAND')` on other platforms.
"""

EPOLLWRNORM: int
"""
Reference `select.EPOLLWRNORM` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'EPOLLWRNORM')` on other platforms.
"""

EPOLL_CLOEXEC: int
"""
Reference `select.EPOLL_CLOEXEC` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'EPOLL_CLOEXEC')` on other platforms.
"""

EPOLLWAKEUP: int
"""
Reference `select.EPOLLWAKEUP` by name instead of assuming a particular numeric value. Check availability with `hasattr(select, 'EPOLLWAKEUP')` on other platforms.
"""

class devpoll:
  """
  Returns a `/dev/poll` polling object; see section `devpoll-objects` below for the methods supported by devpoll objects.
  """

  def close(self) -> None:
    """
    Close the file descriptor of the polling object.
    """
    ...

  closed: bool
  """
  `True` if the polling object is closed.
  """

  def fileno(self) -> int:
    """
    Return the file descriptor number of the polling object.
    """
    ...

  def register(self, fd: FileDescriptorLike, eventmask: int=...) -> None:
    """
    Register a file descriptor with the polling object.  Future calls to the
    """
    ...

  def modify(self, fd: FileDescriptorLike, eventmask: int=...) -> None:
    """
    This method does an `unregister` followed by a
    """
    ...

  def unregister(self, fd: FileDescriptorLike) -> None:
    """
    Remove a file descriptor being tracked by a polling object.  Just like the
    """
    ...

  def poll(self, timeout: float | None=None) -> list[tuple[int, int]]:
    """
    Polls the set of registered file descriptors, and returns a possibly empty list containing `(fd, event)` 2-tuples for the descriptors that have events or errors to report. *fd* is the file descriptor, and *event* is a bitmask with bits set for the reported events for that descriptor --- `POLLIN` for waiting input, `POLLOUT` to indicate that the descriptor can be written to, and so forth. An empty list indicates that the call timed out and no file descriptors had any events to report.
    """
    ...
