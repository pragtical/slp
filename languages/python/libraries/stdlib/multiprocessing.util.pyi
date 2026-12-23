"""
Import `multiprocessing.util` for util support. Its public interface includes `sub_debug`, `debug`, `info` and `warn`.
"""

NOTSET: int
"""
Declared as `NOTSET = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

SUBDEBUG: int
"""
Declared as `SUBDEBUG = 5`. Use the symbolic name because values can differ between platforms or releases.
"""

DEBUG: int
"""
Declared as `DEBUG = 10`. Use the symbolic name because values can differ between platforms or releases.
"""

INFO: int
"""
Declared as `INFO = 20`. Use the symbolic name because values can differ between platforms or releases.
"""

SUBWARNING: int
"""
Declared as `SUBWARNING = 25`. Use the symbolic name because values can differ between platforms or releases.
"""

WARNING: int
"""
Declared as `WARNING = 30`. Use the symbolic name because values can differ between platforms or releases.
"""

LOGGER_NAME: str
"""
Reference `multiprocessing.util.LOGGER_NAME` by name instead of assuming a particular numeric value. Check availability with `hasattr(multiprocessing.util, 'LOGGER_NAME')` on other platforms.
"""

DEFAULT_LOGGING_FORMAT: str
"""
Reference `multiprocessing.util.DEFAULT_LOGGING_FORMAT` by name instead of assuming a particular numeric value. Check availability with `hasattr(multiprocessing.util, 'DEFAULT_LOGGING_FORMAT')` on other platforms.
"""

def sub_debug(msg: object, *args: object) -> None:
  """
  Sub debug using `util`. Supply `msg` to select the input.
  """
  ...

def debug(msg: object, *args: object) -> None:
  """
  Debug using `util`. Supply `msg` to select the input.
  """
  ...

def info(msg: object, *args: object) -> None:
  """
  Info using `util`. Supply `msg` to select the input.
  """
  ...

def warn(msg: object, *args: object) -> None:
  """
  Warn using `util`. Supply `msg` to select the input.
  """
  ...

def sub_warning(msg: object, *args: object) -> None:
  """
  Sub warning using `util`. Supply `msg` to select the input.
  """
  ...

def get_logger() -> Logger:
  """
  Returns logger used by multiprocessing
  """
  ...

def log_to_stderr(level: _LoggingLevel | None=None) -> Logger:
  """
  Turn on logging and add a handler which prints to stderr
  """
  ...

def is_abstract_socket_namespace(address: str | bytes | None) -> bool:
  """
  Return whether `util` is abstract socket namespace.
  """
  ...

abstract_sockets_supported: bool
"""
Access `multiprocessing.util.abstract_sockets_supported` as a `bool` value after importing `multiprocessing.util`.
"""

def get_temp_dir() -> str:
  """
  Read temp directory from `util`.
  """
  ...

def register_after_fork(obj: _T, func: Callable[[_T], object]) -> None:
  """
  Register after fork for `util`.
  """
  ...

class Finalize:
  """
  Class which supports object finalization using weakrefs
  """

  def cancel(self) -> None:
    """
    Cancel finalization of the object
    """
    ...

  def still_active(self) -> bool:
    """
    Return whether this finalizer is still waiting to invoke callback
    """
    ...

def is_exiting() -> bool:
  """
  Returns true if the process is shutting down
  """
  ...

class ForkAwareThreadLock:
  """
  Represents fork aware thread lock in `multiprocessing.util`. Refer to it as `multiprocessing.util.ForkAwareThreadLock` in annotations and type checks.
  """

  acquire: Callable[[bool, float], bool]
  """
  Read `value.acquire` on a `ForkAwareThreadLock` instance. The annotated type is `Callable[[bool, float], bool]`.
  """

  release: Callable[[], None]
  """
  Read `value.release` on a `ForkAwareThreadLock` instance. Handle `None` before using the value.
  """

class ForkAwareLocal:
  """
  Thread-local data
  """

MAXFD: int
"""
Reference `multiprocessing.util.MAXFD` by name instead of assuming a particular numeric value. Check availability with `hasattr(multiprocessing.util, 'MAXFD')` on other platforms.
"""

def close_all_fds_except(fds: Iterable[int]) -> None:
  """
  Close all fds except for `util`. For a `util` instance, call `obj.close_all_fds_except(fds)`.
  """
  ...

def spawnv_passfds(path: bytes, args: Sequence[ConvertibleToInt], passfds: Sequence[int]) -> int:
  """
  Spawnv passfds for `util`. For a `util` instance, call `obj.spawnv_passfds(path, args, passfds)`.
  """
  ...
