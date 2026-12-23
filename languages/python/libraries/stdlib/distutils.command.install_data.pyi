"""
Use `import distutils.command.install_data` to access install data support. Available for compatibility with earlier Python versions.
"""

class install_data(Command):
  """
  Extends `Command` for install data. Use `initialize_options`, `finalize_options`, `run` and `get_inputs` to work with an instance.
  """

  description: str
  """
  Read `value.description` on a `install_data` instance. The annotated type is `str`.
  """

  user_options: ClassVar[list[tuple[str, str | None, str]]]
  """
  Read `value.user_options` on a `install_data` instance. Handle `None` before using the value.
  """

  boolean_options: ClassVar[list[str]]
  """
  Class attribute. Access it on the class with `distutils.command.install_data.install_data.boolean_options`.
  """

  install_dir: Incomplete
  """
  Read `value.install_dir` on a `install_data` instance. The annotated type is `Incomplete`.
  """

  outfiles: Incomplete
  """
  Read `value.outfiles` on a `install_data` instance. The annotated type is `Incomplete`.
  """

  root: Incomplete
  """
  Read `value.root` on a `install_data` instance. The annotated type is `Incomplete`.
  """

  force: int
  """
  Read `value.force` on a `install_data` instance. The annotated type is `int`.
  """

  data_files: Incomplete
  """
  Read `value.data_files` on a `install_data` instance. The annotated type is `Incomplete`.
  """

  warn_dir: int
  """
  Read `value.warn_dir` on a `install_data` instance. The annotated type is `int`.
  """

  def initialize_options(self) -> None:
    """
    Set the initial values of this build command’s options before configuration files and command-line arguments are applied.
    """
    ...

  def finalize_options(self) -> None:
    """
    Delegates to `self.set_undefined_options('install', ('install_data', 'install_dir'), ('root', 'root'), ('force', 'force'))`.
    """
    ...

  def run(self) -> None:
    """
    Execute the `install_data` packaging command using its finalized options. Use `Distribution.run_command()` to arrange initialization.
    """
    ...

  def get_inputs(self) -> Any:
    """
    Read inputs from `install_data`.
    """
    ...

  def get_outputs(self) -> Any:
    """
    Returns `self.outfiles`.
    """
    ...
