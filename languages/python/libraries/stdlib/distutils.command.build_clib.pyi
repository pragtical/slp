"""
Removed in Python 3.12. Import `distutils.command.build_clib` for build clib support. Its public interface includes `show_compilers`.
"""

def show_compilers() -> None:
  """
  Display compilers for `build_clib`.
  """
  ...

class build_clib(Command):
  """
  Extends `Command` for build clib. Use `initialize_options`, `finalize_options`, `run` and `check_library_list` to work with an instance.
  """

  description: str
  """
  Read `value.description` on a `build_clib` instance. The annotated type is `str`.
  """

  user_options: ClassVar[list[tuple[str, str, str]]]
  """
  Class attribute. Access it on the class with `distutils.command.build_clib.build_clib.user_options`.
  """

  boolean_options: ClassVar[list[str]]
  """
  Class attribute. Access it on the class with `distutils.command.build_clib.build_clib.boolean_options`.
  """

  help_options: ClassVar[list[tuple[str, str | None, str, Callable[[], Unused]]]]
  """
  Read `value.help_options` on a `build_clib` instance. Handle `None` before using the value.
  """

  build_clib: Incomplete
  """
  Read `value.build_clib` on a `build_clib` instance. The annotated type is `Incomplete`.
  """

  build_temp: Incomplete
  """
  Read `value.build_temp` on a `build_clib` instance. The annotated type is `Incomplete`.
  """

  libraries: Incomplete
  """
  Read `value.libraries` on a `build_clib` instance. The annotated type is `Incomplete`.
  """

  include_dirs: Incomplete
  """
  Read `value.include_dirs` on a `build_clib` instance. The annotated type is `Incomplete`.
  """

  define: Incomplete
  """
  Read `value.define` on a `build_clib` instance. The annotated type is `Incomplete`.
  """

  undef: Incomplete
  """
  Read `value.undef` on a `build_clib` instance. The annotated type is `Incomplete`.
  """

  debug: Incomplete
  """
  Read `value.debug` on a `build_clib` instance. The annotated type is `Incomplete`.
  """

  force: int
  """
  Read `value.force` on a `build_clib` instance. The annotated type is `int`.
  """

  compiler: Incomplete
  """
  Read `value.compiler` on a `build_clib` instance. The annotated type is `Incomplete`.
  """

  def initialize_options(self) -> None:
    """
    Set the initial values of this build command’s options before configuration files and command-line arguments are applied.
    """
    ...

  def finalize_options(self) -> None:
    """
    Validate the parsed options and fill in dependent defaults before running the build command.
    """
    ...

  def run(self) -> None:
    """
    Execute the `build_clib` packaging command using its finalized options. Use `Distribution.run_command()` to arrange initialization.
    """
    ...

  def check_library_list(self, libraries) -> None:
    """
    Ensure that the list of libraries is valid.
    """
    ...

  def get_library_names(self) -> Any:
    """
    Read library names from `build_clib`.
    """
    ...

  def get_source_files(self) -> Any:
    """
    Read source files from `build_clib`.
    """
    ...

  def build_libraries(self, libraries) -> None:
    """
    Build libraries for `build_clib`.
    """
    ...
