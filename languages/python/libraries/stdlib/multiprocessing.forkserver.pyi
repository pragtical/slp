"""
Import `multiprocessing.forkserver` for forkserver support. Its public interface includes `ForkServer`, `main`, `read_signed` and `write_signed`.
"""

MAXFDS_TO_SEND: int
"""
Declared as `MAXFDS_TO_SEND = 256`. Use the symbolic name because values can differ between platforms or releases.
"""

SIGNED_STRUCT: Struct
"""
Reference `multiprocessing.forkserver.SIGNED_STRUCT` by name instead of assuming a particular numeric value. Check availability with `hasattr(multiprocessing.forkserver, 'SIGNED_STRUCT')` on other platforms.
"""

class ForkServer:
  """
  Represents fork server in `multiprocessing.forkserver`. Use `set_forkserver_preload`, `get_inherited_fds`, `connect_to_new_process` and `ensure_running` to work with an instance.
  """

  def set_forkserver_preload(self, modules_names: list[str], *, on_error: Literal['ignore', 'warn', 'fail']='ignore') -> None:
    """
    Set list of module names to try to load in forkserver process.
    """
    ...

  def set_forkserver_preload(self, modules_names: list[str]) -> None:
    """
    Set list of module names to try to load in forkserver process.
    """
    ...

  def get_inherited_fds(self) -> list[int] | None:
    """
    Return list of fds inherited from parent process.
    """
    ...

  def connect_to_new_process(self, fds: Sequence[int]) -> tuple[int, int]:
    """
    Request forkserver to create a child process.
    """
    ...

  def ensure_running(self) -> None:
    """
    Make sure that a fork server is running.
    """
    ...

def main(listener_fd: int | None, alive_r: FileDescriptorLike, preload: Sequence[str], main_path: str | None=None, sys_path: list[str] | None=None, *, sys_argv: list[str] | None=None, authkey_r: int | None=None, on_error: str='ignore') -> None:
  """
  Run forkserver.
  """
  ...

def main(listener_fd: int | None, alive_r: FileDescriptorLike, preload: Sequence[str], main_path: str | None=None, sys_path: list[str] | None=None, *, sys_argv: list[str] | None=None, authkey_r: int | None=None) -> None:
  """
  Run forkserver.
  """
  ...

def main(listener_fd: int | None, alive_r: FileDescriptorLike, preload: Sequence[str], main_path: str | None=None, sys_path: list[str] | None=None, *, sys_argv: list[str] | None=None) -> None:
  """
  Run forkserver.
  """
  ...

def main(listener_fd: int | None, alive_r: FileDescriptorLike, preload: Sequence[str], main_path: str | None=None, sys_path: Unused=None) -> None:
  """
  Run forkserver.
  """
  ...

def read_signed(fd: int) -> Any:
  """
  Read signed from `forkserver`.
  """
  ...

def write_signed(fd: int, n: int) -> None:
  """
  Write signed for `forkserver`.
  """
  ...

ensure_running: _forkserver.ensure_running
"""
Declared as `ensure_running = _forkserver.ensure_running`.
"""

get_inherited_fds: _forkserver.get_inherited_fds
"""
Declared as `get_inherited_fds = _forkserver.get_inherited_fds`.
"""

connect_to_new_process: _forkserver.connect_to_new_process
"""
Declared as `connect_to_new_process = _forkserver.connect_to_new_process`.
"""

set_forkserver_preload: _forkserver.set_forkserver_preload
"""
Declared as `set_forkserver_preload = _forkserver.set_forkserver_preload`.
"""
