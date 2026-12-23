"""
Removed in Python 3.12. Import `distutils.command.build` for build support. Its public interface includes `show_compilers`.
"""

def show_compilers() -> None:
  """
  Display compilers for `build`.
  """
  ...

class build(Command):
  """
  Extends `Command` for build. Use `initialize_options`, `finalize_options`, `run` and `has_pure_modules` to work with an instance.
  """

  description: str
  """
  Read `value.description` on a `build` instance. The annotated type is `str`.
  """

  user_options: ClassVar[list[tuple[str, str | None, str]]]
  """
  Read `value.user_options` on a `build` instance. Handle `None` before using the value.
  """

  boolean_options: ClassVar[list[str]]
  """
  Class attribute. Access it on the class with `distutils.command.build.build.boolean_options`.
  """

  help_options: ClassVar[list[tuple[str, str | None, str, Callable[[], Unused]]]]
  """
  Read `value.help_options` on a `build` instance. Handle `None` before using the value.
  """

  build_base: str
  """
  Read `value.build_base` on a `build` instance. The annotated type is `str`.
  """

  build_purelib: Incomplete
  """
  Read `value.build_purelib` on a `build` instance. The annotated type is `Incomplete`.
  """

  build_platlib: Incomplete
  """
  Read `value.build_platlib` on a `build` instance. The annotated type is `Incomplete`.
  """

  build_lib: Incomplete
  """
  Read `value.build_lib` on a `build` instance. The annotated type is `Incomplete`.
  """

  build_temp: Incomplete
  """
  Read `value.build_temp` on a `build` instance. The annotated type is `Incomplete`.
  """

  build_scripts: Incomplete
  """
  Read `value.build_scripts` on a `build` instance. The annotated type is `Incomplete`.
  """

  compiler: Incomplete
  """
  Read `value.compiler` on a `build` instance. The annotated type is `Incomplete`.
  """

  plat_name: Incomplete
  """
  Read `value.plat_name` on a `build` instance. The annotated type is `Incomplete`.
  """

  debug: Incomplete
  """
  Read `value.debug` on a `build` instance. The annotated type is `Incomplete`.
  """

  force: int
  """
  Read `value.force` on a `build` instance. The annotated type is `int`.
  """

  executable: Incomplete
  """
  Read `value.executable` on a `build` instance. The annotated type is `Incomplete`.
  """

  parallel: Incomplete
  """
  Read `value.parallel` on a `build` instance. The annotated type is `Incomplete`.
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
    Execute the `build` packaging command using its finalized options. Use `Distribution.run_command()` to arrange initialization.
    """
    ...

  def has_pure_modules(self) -> Any:
    """
    Returns `self.distribution.has_pure_modules()`.
    """
    ...

  def has_c_libraries(self) -> Any:
    """
    Returns `self.distribution.has_c_libraries()`.
    """
    ...

  def has_ext_modules(self) -> Any:
    """
    Returns `self.distribution.has_ext_modules()`.
    """
    ...

  def has_scripts(self) -> Any:
    """
    Returns `self.distribution.has_scripts()`.
    """
    ...

  sub_commands: ClassVar[list[tuple[str, Callable[[Any], bool] | None]]]
  """
  Read `value.sub_commands` on a `build` instance. Handle `None` before using the value.
  """
