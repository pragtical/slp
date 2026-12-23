"""
Use `import distutils.command.clean` to access clean support. Available for compatibility with earlier Python versions.
"""

class clean(Command):
  """
  Extends `Command` for clean. Use `initialize_options`, `finalize_options` and `run` to work with an instance.
  """

  description: str
  """
  Read `value.description` on a `clean` instance. The annotated type is `str`.
  """

  user_options: ClassVar[list[tuple[str, str | None, str]]]
  """
  Read `value.user_options` on a `clean` instance. Handle `None` before using the value.
  """

  boolean_options: ClassVar[list[str]]
  """
  Class attribute. Access it on the class with `distutils.command.clean.clean.boolean_options`.
  """

  build_base: Incomplete
  """
  Read `value.build_base` on a `clean` instance. The annotated type is `Incomplete`.
  """

  build_lib: Incomplete
  """
  Read `value.build_lib` on a `clean` instance. The annotated type is `Incomplete`.
  """

  build_temp: Incomplete
  """
  Read `value.build_temp` on a `clean` instance. The annotated type is `Incomplete`.
  """

  build_scripts: Incomplete
  """
  Read `value.build_scripts` on a `clean` instance. The annotated type is `Incomplete`.
  """

  bdist_base: Incomplete
  """
  Read `value.bdist_base` on a `clean` instance. The annotated type is `Incomplete`.
  """

  all: Incomplete
  """
  Read `value.all` on a `clean` instance. The annotated type is `Incomplete`.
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
    Execute the `clean` packaging command using its finalized options. Use `Distribution.run_command()` to arrange initialization.
    """
    ...
