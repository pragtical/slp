"""
Import `multiprocessing.spawn` for spawn support. Its public interface includes `set_executable`, `get_executable`, `is_forking` and `freeze_support`.
"""

WINEXE: bool
"""
Reference `multiprocessing.spawn.WINEXE` by name instead of assuming a particular numeric value. Check availability with `hasattr(multiprocessing.spawn, 'WINEXE')` on other platforms.
"""

WINSERVICE: bool
"""
Reference `multiprocessing.spawn.WINSERVICE` by name instead of assuming a particular numeric value. Check availability with `hasattr(multiprocessing.spawn, 'WINSERVICE')` on other platforms.
"""

def set_executable(exe: str) -> None:
  """
  Set the path of the Python interpreter to use when starting a child process. (By default `sys.executable` is used). Embedders will probably need to do something like .
  """
  ...

def get_executable() -> str:
  """
  Read executable from `spawn`.
  """
  ...

def is_forking(argv: Sequence[str]) -> bool:
  """
  Return whether commandline indicates we are forking
  """
  ...

def freeze_support() -> None:
  """
  Run code for process object if this in not the main process
  """
  ...

def get_command_line(**kwds: Any) -> list[str]:
  """
  Returns prefix of command line used for spawning a child process
  """
  ...

def spawn_main(pipe_handle: int, parent_pid: int | None=None, tracker_fd: int | None=None) -> None:
  """
  Run code specified by data received over pipe
  """
  ...

def get_preparation_data(name: str) -> dict[str, Any]:
  """
  Return info about parent needed by child to unpickle process object
  """
  ...

old_main_modules: list[ModuleType]
"""
Access `multiprocessing.spawn.old_main_modules` as a `list[ModuleType]` value after importing `multiprocessing.spawn`.
"""

def prepare(data: Mapping[str, Any]) -> None:
  """
  Try to get current process ready to unpickle process object
  """
  ...

def import_main_path(main_path: str) -> None:
  """
  Set sys.modules['__main__'] to module at main_path
  """
  ...
