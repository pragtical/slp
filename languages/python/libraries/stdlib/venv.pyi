"""
Virtual environment (venv) package for Python. Based on PEP 405.
"""

logger: logging.Logger
"""
Access `venv.logger` as a `logging.Logger` value after importing `venv`.
"""

CORE_VENV_DEPS: tuple[str, ...]
"""
Reference `venv.CORE_VENV_DEPS` by name instead of assuming a particular numeric value. Check availability with `hasattr(venv, 'CORE_VENV_DEPS')` on other platforms.
"""

class EnvBuilder:
  """
  This class exists to allow virtual environment creation to be customized. The constructor parameters determine the builder's behaviour when called upon to create a virtual environment.
  """

  system_site_packages: bool
  """
  Read `value.system_site_packages` on a `EnvBuilder` instance. The annotated type is `bool`.
  """

  clear: bool
  """
  Read `value.clear` on a `EnvBuilder` instance. The annotated type is `bool`.
  """

  symlinks: bool
  """
  Read `value.symlinks` on a `EnvBuilder` instance. The annotated type is `bool`.
  """

  upgrade: bool
  """
  Read `value.upgrade` on a `EnvBuilder` instance. The annotated type is `bool`.
  """

  with_pip: bool
  """
  Read `value.with_pip` on a `EnvBuilder` instance. The annotated type is `bool`.
  """

  prompt: str | None
  """
  Read `value.prompt` on a `EnvBuilder` instance. Handle `None` before using the value.
  """

  def create(self, env_dir: StrOrBytesPath) -> None:
    """
    Create a virtual environment in a directory.
    """
    ...

  def clear_directory(self, path: StrOrBytesPath) -> None:
    """
    Clear directory for `EnvBuilder`. For a `EnvBuilder` instance, call `obj.clear_directory(path)`.
    """
    ...

  def ensure_directories(self, env_dir: StrOrBytesPath) -> SimpleNamespace:
    """
    Create the directories for the environment.
    """
    ...

  def create_configuration(self, context: SimpleNamespace) -> None:
    """
    Create a configuration file indicating where the environment's Python was copied from, and whether the system site-packages should be made available in the environment.
    """
    ...

  def symlink_or_copy(self, src: StrOrBytesPath, dst: StrOrBytesPath, relative_symlinks_ok: bool=False) -> None:
    """
    Try symlinking a file, and if that fails, fall back to copying. (Unused on Windows, because we can't just copy a failed symlink file: we switch to a different set of files instead.)
    """
    ...

  def setup_python(self, context: SimpleNamespace) -> None:
    """
    Creates a copy or symlink to the Python executable in the environment. On POSIX systems, if a specific executable `python3.x` was used, symlinks to `python` and `python3` will be created pointing to that executable, unless files with those names already exist.
    """
    ...

  def setup_scripts(self, context: SimpleNamespace) -> None:
    """
    Set up scripts into the created environment from a directory.
    """
    ...

  def post_setup(self, context: SimpleNamespace) -> None:
    """
    Hook for post-setup modification of the venv. Subclasses may install additional packages or scripts here, add activation shell scripts, etc.
    """
    ...

  def replace_variables(self, text: str, context: SimpleNamespace) -> str:
    """
    Replace variable placeholders in script text with context-specific variables.
    """
    ...

  def install_scripts(self, context: SimpleNamespace, path: str) -> None:
    """
    Install scripts into the created environment from a directory.
    """
    ...

  def upgrade_dependencies(self, context: SimpleNamespace) -> None:
    """
    Upgrades the core venv dependency packages (currently `pip`) in the environment. This is done by shelling out to the `pip` executable in the environment.
    """
    ...

  def create_git_ignore_file(self, context: SimpleNamespace) -> None:
    """
    Create a .gitignore file in the environment directory.
    """
    ...

def create(env_dir: StrOrBytesPath, system_site_packages: bool=False, clear: bool=False, symlinks: bool=False, with_pip: bool=False, prompt: str | None=None, upgrade_deps: bool=False, *, scm_ignore_files: Iterable[str]=...) -> None:
  """
  Create a virtual environment in a directory.
  """
  ...

def create(env_dir: StrOrBytesPath, system_site_packages: bool=False, clear: bool=False, symlinks: bool=False, with_pip: bool=False, prompt: str | None=None, upgrade_deps: bool=False) -> None:
  """
  Create a virtual environment in a directory.
  """
  ...

def main(args: Sequence[str] | None=None) -> None:
  """
  Entry point for the `venv` command-line interface.
  """
  ...
