"""
Removed in Python 3.12. Import `distutils.spawn` for spawn support. Its public interface includes `find_executable`.
"""

def spawn(cmd: Iterable[str], search_path: bool | Literal[0, 1]=1, verbose: bool | Literal[0, 1]=0, dry_run: bool | Literal[0, 1]=0) -> None:
  """
  Run another program, specified as a command list 'cmd', in a new process.
  """
  ...

def find_executable(executable: str, path: str | None=None) -> str | None:
  """
  Tries to find 'executable' in the directories listed in 'path'.
  """
  ...
