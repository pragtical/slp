"""
Use `import distutils.command.install_headers` to access install headers support. Available for compatibility with earlier Python versions.
"""

class install_headers(Command):
  """
  Extends `Command` for install headers. Use `initialize_options`, `finalize_options`, `run` and `get_inputs` to work with an instance.
  """

  description: str
  """
  Read `value.description` on a `install_headers` instance. The annotated type is `str`.
  """

  user_options: ClassVar[list[tuple[str, str, str]]]
  """
  Class attribute. Access it on the class with `distutils.command.install_headers.install_headers.user_options`.
  """

  boolean_options: ClassVar[list[str]]
  """
  Class attribute. Access it on the class with `distutils.command.install_headers.install_headers.boolean_options`.
  """

  install_dir: Incomplete
  """
  Read `value.install_dir` on a `install_headers` instance. The annotated type is `Incomplete`.
  """

  force: int
  """
  Read `value.force` on a `install_headers` instance. The annotated type is `int`.
  """

  outfiles: Incomplete
  """
  Read `value.outfiles` on a `install_headers` instance. The annotated type is `Incomplete`.
  """

  def initialize_options(self) -> None:
    """
    Set the initial values of this build command’s options before configuration files and command-line arguments are applied.
    """
    ...

  def finalize_options(self) -> None:
    """
    Delegates to `self.set_undefined_options('install', ('install_headers', 'install_dir'), ('force', 'force'))`.
    """
    ...

  def run(self) -> None:
    """
    Execute the `install_headers` packaging command using its finalized options. Use `Distribution.run_command()` to arrange initialization.
    """
    ...

  def get_inputs(self) -> Any:
    """
    Read inputs from `install_headers`.
    """
    ...

  def get_outputs(self) -> Any:
    """
    Returns `self.outfiles`.
    """
    ...
