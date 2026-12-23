"""
Use `import distutils.command.install` to access install support. Available for compatibility with earlier Python versions.
"""

HAS_USER_SITE: bool
"""
Reference `distutils.command.install.HAS_USER_SITE` by name instead of assuming a particular numeric value. Check availability with `hasattr(distutils.command.install, 'HAS_USER_SITE')` on other platforms.
"""

SCHEME_KEYS: tuple[Literal['purelib'], Literal['platlib'], Literal['headers'], Literal['scripts'], Literal['data']]
"""
Reference `distutils.command.install.SCHEME_KEYS` by name instead of assuming a particular numeric value. Check availability with `hasattr(distutils.command.install, 'SCHEME_KEYS')` on other platforms.
"""

INSTALL_SCHEMES: dict[str, dict[str, str]]
"""
Reference `distutils.command.install.INSTALL_SCHEMES` by name instead of assuming a particular numeric value. Check availability with `hasattr(distutils.command.install, 'INSTALL_SCHEMES')` on other platforms.
"""

class install(Command):
  """
  Extends `Command` for install. Use `initialize_options`, `finalize_options`, `dump_dirs` and `finalize_unix` to work with an instance.
  """

  description: str
  """
  Read `value.description` on a `install` instance. The annotated type is `str`.
  """

  user_options: ClassVar[list[tuple[str, str | None, str]]]
  """
  Read `value.user_options` on a `install` instance. Handle `None` before using the value.
  """

  boolean_options: ClassVar[list[str]]
  """
  Class attribute. Access it on the class with `distutils.command.install.install.boolean_options`.
  """

  negative_opt: ClassVar[dict[str, str]]
  """
  Class attribute. Access it on the class with `distutils.command.install.install.negative_opt`.
  """

  prefix: str | None
  """
  Read `value.prefix` on a `install` instance. Handle `None` before using the value.
  """

  exec_prefix: Incomplete
  """
  Read `value.exec_prefix` on a `install` instance. The annotated type is `Incomplete`.
  """

  home: str | None
  """
  Read `value.home` on a `install` instance. Handle `None` before using the value.
  """

  user: bool
  """
  Read `value.user` on a `install` instance. The annotated type is `bool`.
  """

  install_base: Incomplete
  """
  Read `value.install_base` on a `install` instance. The annotated type is `Incomplete`.
  """

  install_platbase: Incomplete
  """
  Read `value.install_platbase` on a `install` instance. The annotated type is `Incomplete`.
  """

  root: str | None
  """
  Read `value.root` on a `install` instance. Handle `None` before using the value.
  """

  install_purelib: Incomplete
  """
  Read `value.install_purelib` on a `install` instance. The annotated type is `Incomplete`.
  """

  install_platlib: Incomplete
  """
  Read `value.install_platlib` on a `install` instance. The annotated type is `Incomplete`.
  """

  install_headers: Incomplete
  """
  Read `value.install_headers` on a `install` instance. The annotated type is `Incomplete`.
  """

  install_lib: str | None
  """
  Read `value.install_lib` on a `install` instance. Handle `None` before using the value.
  """

  install_scripts: Incomplete
  """
  Read `value.install_scripts` on a `install` instance. The annotated type is `Incomplete`.
  """

  install_data: Incomplete
  """
  Read `value.install_data` on a `install` instance. The annotated type is `Incomplete`.
  """

  install_userbase: Incomplete
  """
  Read `value.install_userbase` on a `install` instance. The annotated type is `Incomplete`.
  """

  install_usersite: Incomplete
  """
  Read `value.install_usersite` on a `install` instance. The annotated type is `Incomplete`.
  """

  compile: Incomplete
  """
  Read `value.compile` on a `install` instance. The annotated type is `Incomplete`.
  """

  optimize: Incomplete
  """
  Read `value.optimize` on a `install` instance. The annotated type is `Incomplete`.
  """

  extra_path: Incomplete
  """
  Read `value.extra_path` on a `install` instance. The annotated type is `Incomplete`.
  """

  install_path_file: int
  """
  Read `value.install_path_file` on a `install` instance. The annotated type is `int`.
  """

  force: int
  """
  Read `value.force` on a `install` instance. The annotated type is `int`.
  """

  skip_build: int
  """
  Read `value.skip_build` on a `install` instance. The annotated type is `int`.
  """

  warn_dir: int
  """
  Read `value.warn_dir` on a `install` instance. The annotated type is `int`.
  """

  build_base: Incomplete
  """
  Read `value.build_base` on a `install` instance. The annotated type is `Incomplete`.
  """

  build_lib: Incomplete
  """
  Read `value.build_lib` on a `install` instance. The annotated type is `Incomplete`.
  """

  record: Incomplete
  """
  Read `value.record` on a `install` instance. The annotated type is `Incomplete`.
  """

  def initialize_options(self) -> None:
    """
    Initializes options.
    """
    ...

  config_vars: Incomplete
  """
  Read `value.config_vars` on a `install` instance. The annotated type is `Incomplete`.
  """

  install_libbase: Incomplete
  """
  Read `value.install_libbase` on a `install` instance. The annotated type is `Incomplete`.
  """

  def finalize_options(self) -> None:
    """
    Finalizes options.
    """
    ...

  def dump_dirs(self, msg) -> None:
    """
    Dumps the list of user options.
    """
    ...

  def finalize_unix(self) -> None:
    """
    Finalizes options for posix platforms.
    """
    ...

  def finalize_other(self) -> None:
    """
    Finalizes options for non-posix platforms
    """
    ...

  def select_scheme(self, name) -> None:
    """
    Sets the install directories by applying the install schemes.
    """
    ...

  def expand_basedirs(self) -> None:
    """
    Calls `os.path.expanduser` on install_base, install_platbase and root.
    """
    ...

  def expand_dirs(self) -> None:
    """
    Calls `os.path.expanduser` on install dirs.
    """
    ...

  def convert_paths(self, *names) -> None:
    """
    Convert paths for `install`.
    """
    ...

  path_file: Incomplete
  """
  Read `value.path_file` on a `install` instance. The annotated type is `Incomplete`.
  """

  extra_dirs: Incomplete
  """
  Read `value.extra_dirs` on a `install` instance. The annotated type is `Incomplete`.
  """

  def handle_extra_path(self) -> None:
    """
    Handle extra path for `install`.
    """
    ...

  def change_roots(self, *names) -> None:
    """
    Change the install directories pointed by name using root.
    """
    ...

  def create_home_path(self) -> None:
    """
    Create directories under ~.
    """
    ...

  def run(self) -> None:
    """
    Runs the command.
    """
    ...

  def create_path_file(self) -> None:
    """
    Creates the .pth file
    """
    ...

  def get_outputs(self) -> Any:
    """
    Assembles the outputs of all the sub-commands.
    """
    ...

  def get_inputs(self) -> Any:
    """
    Returns the inputs of all the sub-commands
    """
    ...

  def has_lib(self) -> Any:
    """
    Returns true if the current distribution has any Python modules to install.
    """
    ...

  def has_headers(self) -> Any:
    """
    Returns true if the current distribution has any headers to install.
    """
    ...

  def has_scripts(self) -> Any:
    """
    Returns true if the current distribution has any scripts to. install.
    """
    ...

  def has_data(self) -> Any:
    """
    Returns true if the current distribution has any data to. install.
    """
    ...

  sub_commands: ClassVar[list[tuple[str, Callable[[Any], bool] | None]]]
  """
  Read `value.sub_commands` on a `install` instance. Handle `None` before using the value.
  """
