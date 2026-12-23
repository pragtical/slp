"""
Use `import distutils.command.install_lib` to access install lib support. Available for compatibility with earlier Python versions.
"""

PYTHON_SOURCE_EXTENSION: str
"""
Declared as `PYTHON_SOURCE_EXTENSION = '.py'`. Use the symbolic name because values can differ between platforms or releases.
"""

class install_lib(Command):
  """
  Extends `Command` for install lib. Use `initialize_options`, `finalize_options`, `run` and `build` to work with an instance.
  """

  description: str
  """
  Read `value.description` on a `install_lib` instance. The annotated type is `str`.
  """

  user_options: ClassVar[list[tuple[str, str | None, str]]]
  """
  Read `value.user_options` on a `install_lib` instance. Handle `None` before using the value.
  """

  boolean_options: ClassVar[list[str]]
  """
  Class attribute. Access it on the class with `distutils.command.install_lib.install_lib.boolean_options`.
  """

  negative_opt: ClassVar[dict[str, str]]
  """
  Class attribute. Access it on the class with `distutils.command.install_lib.install_lib.negative_opt`.
  """

  install_dir: Incomplete
  """
  Read `value.install_dir` on a `install_lib` instance. The annotated type is `Incomplete`.
  """

  build_dir: Incomplete
  """
  Read `value.build_dir` on a `install_lib` instance. The annotated type is `Incomplete`.
  """

  force: int
  """
  Read `value.force` on a `install_lib` instance. The annotated type is `int`.
  """

  compile: Incomplete
  """
  Read `value.compile` on a `install_lib` instance. The annotated type is `Incomplete`.
  """

  optimize: Incomplete
  """
  Read `value.optimize` on a `install_lib` instance. The annotated type is `Incomplete`.
  """

  skip_build: Incomplete
  """
  Read `value.skip_build` on a `install_lib` instance. The annotated type is `Incomplete`.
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
    Execute the `install_lib` packaging command using its finalized options. Use `Distribution.run_command()` to arrange initialization.
    """
    ...

  def build(self) -> None:
    """
    Build using `install_lib`. Use `install_lib.install_lib.build` from `distutils.command.install_lib`.
    """
    ...

  def install(self) -> Any:
    """
    Install using `install_lib`. Use `install_lib.install_lib.install` from `distutils.command.install_lib`.
    """
    ...

  def byte_compile(self, files) -> None:
    """
    Byte compile using `install_lib`. Supply `files` to select the input.
    """
    ...

  def get_outputs(self) -> Any:
    """
    Return the list of files that would be installed if this command were actually run. Not affected by the "dry-run" flag or whether modules have actually been built yet.
    """
    ...

  def get_inputs(self) -> Any:
    """
    Get the list of files that are input to this command, ie. the files that get installed as they are named in the build tree. The files in this list correspond one-to-one to the output filenames returned by 'get_outputs()'.
    """
    ...
