"""
Append module search paths for third-party packages to sys.path.
"""

PREFIXES: list[str]
"""
A list of prefixes for site-packages directories.
"""

ENABLE_USER_SITE: bool | None
"""
Flag showing the status of the user site-packages directory.  `True` means that it is enabled and was added to `sys.path`.  `False` means that it was disabled by user request (with `-s` or
"""

USER_SITE: str | None
"""
Path to the user site-packages for the running Python.  Can be `None` if
"""

USER_BASE: str | None
"""
Path to the base directory for the user site-packages.  Can be `None` if
"""

def main() -> None:
  """
  Add standard site-specific directories to the module search path.
  """
  ...

def abs_paths() -> None:
  """
  Set all module __file__ and __cached__ attributes to an absolute path
  """
  ...

def addpackage(sitedir: StrPath, name: StrPath, known_paths: set[str] | None) -> set[str] | None:
  """
  Process a .pth file within the site-packages directory: For each line in the file, either combine it with sitedir to a path and add that to known_paths, or execute it if it starts with 'import '.
  """
  ...

class StartupState:
  """
  Represents startup state in `site`. Use `addsitedir`, `addusersitepackages`, `addsitepackages` and `process` to work with an instance.
  """

  def addsitedir(self, sitedir: str) -> None:
    """
    Add a directory to sys.path and process its `.pth` files. Typically used in `sitecustomize` or `usercustomize` (see above).
    """
    ...

  def addusersitepackages(self) -> None:
    """
    Addusersitepackages using `StartupState`. Use `site.StartupState.addusersitepackages` from `site`.
    """
    ...

  def addsitepackages(self, prefixes: Iterable[str] | None=None) -> None:
    """
    Addsitepackages for `StartupState`. For a `StartupState` instance, call `obj.addsitepackages(prefixes)`.
    """
    ...

  def process(self) -> None:
    """
    Process using `StartupState`. Use `site.StartupState.process` from `site`.
    """
    ...

def addsitedir(sitedir: str, known_paths: set[str] | None=None) -> None:
  """
  Add 'sitedir' argument to sys.path if missing and handle .pth files in 'sitedir'
  """
  ...

def addsitepackages(known_paths: set[str] | None, prefixes: Iterable[str] | None=None) -> set[str] | None:
  """
  Add site-packages to sys.path
  """
  ...

def addusersitepackages(known_paths: set[str] | None) -> set[str] | None:
  """
  Add a per user site-package to sys.path
  """
  ...

def check_enableusersite() -> bool | None:
  """
  Check if user site directory is safe for inclusion
  """
  ...

def gethistoryfile() -> str:
  """
  Check if the PYTHON_HISTORY environment variable is set and define it as the .python_history file. If PYTHON_HISTORY is not set, use the default .python_history file.
  """
  ...

def enablerlcompleter() -> None:
  """
  Enable default readline configuration on interactive prompts, by registering a sys.__interactivehook__.
  """
  ...

def register_readline() -> None:
  """
  Configure readline completion on interactive prompts.
  """
  ...

def execsitecustomize() -> None:
  """
  Run custom site specific code, if available.
  """
  ...

def execusercustomize() -> None:
  """
  Run custom user specific code, if available.
  """
  ...

def getsitepackages(prefixes: Iterable[str] | None=None) -> list[str]:
  """
  Returns a list containing all global site-packages directories.
  """
  ...

def getuserbase() -> str:
  """
  Returns the `user base` directory path.
  """
  ...

def getusersitepackages() -> str:
  """
  Returns the user-specific site-packages directory path.
  """
  ...

def makepath(*paths: StrPath) -> tuple[str, str]:
  """
  Makepath using `site`. The result is returned as `tuple[str, str]`.
  """
  ...

def removeduppaths() -> set[str]:
  """
  Remove duplicate entries from sys.path along with making them absolute
  """
  ...

def setcopyright() -> None:
  """
  Set 'copyright' and 'credits' in builtins
  """
  ...

def sethelper() -> None:
  """
  Sethelper using `site`. Use `site.sethelper` from `site`.
  """
  ...

def setquit() -> None:
  """
  Define new builtins 'quit' and 'exit'.
  """
  ...

def venv(known_paths: set[str] | None) -> set[str] | None:
  """
  Venv for `site`. Call `site.venv(known_paths)`.
  """
  ...
