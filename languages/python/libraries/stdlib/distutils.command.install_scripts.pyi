"""
Use `import distutils.command.install_scripts` to access install scripts support. Available for compatibility with earlier Python versions.
"""

class install_scripts(Command):
  """
  Extends `Command` for install scripts. Use `initialize_options`, `finalize_options`, `run` and `get_inputs` to work with an instance.
  """

  description: str
  """
  Read `value.description` on a `install_scripts` instance. The annotated type is `str`.
  """

  user_options: ClassVar[list[tuple[str, str | None, str]]]
  """
  Read `value.user_options` on a `install_scripts` instance. Handle `None` before using the value.
  """

  boolean_options: ClassVar[list[str]]
  """
  Class attribute. Access it on the class with `distutils.command.install_scripts.install_scripts.boolean_options`.
  """

  install_dir: Incomplete
  """
  Read `value.install_dir` on a `install_scripts` instance. The annotated type is `Incomplete`.
  """

  force: int
  """
  Read `value.force` on a `install_scripts` instance. The annotated type is `int`.
  """

  build_dir: Incomplete
  """
  Read `value.build_dir` on a `install_scripts` instance. The annotated type is `Incomplete`.
  """

  skip_build: Incomplete
  """
  Read `value.skip_build` on a `install_scripts` instance. The annotated type is `Incomplete`.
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

  outfiles: Incomplete
  """
  Read `value.outfiles` on a `install_scripts` instance. The annotated type is `Incomplete`.
  """

  def run(self) -> None:
    """
    Execute the `install_scripts` packaging command using its finalized options. Use `Distribution.run_command()` to arrange initialization.
    """
    ...

  def get_inputs(self) -> Any:
    """
    Read inputs from `install_scripts`.
    """
    ...

  def get_outputs(self) -> Any:
    """
    Read outputs from `install_scripts`.
    """
    ...
