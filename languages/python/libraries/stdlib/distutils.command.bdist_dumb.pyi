"""
Use `import distutils.command.bdist_dumb` to access bdist dumb support. Available for compatibility with earlier Python versions.
"""

class bdist_dumb(Command):
  """
  Extends `Command` for bdist dumb. Use `initialize_options`, `finalize_options` and `run` to work with an instance.
  """

  description: str
  """
  Read `value.description` on a `bdist_dumb` instance. The annotated type is `str`.
  """

  user_options: ClassVar[list[tuple[str, str | None, str]]]
  """
  Read `value.user_options` on a `bdist_dumb` instance. Handle `None` before using the value.
  """

  boolean_options: ClassVar[list[str]]
  """
  Class attribute. Access it on the class with `distutils.command.bdist_dumb.bdist_dumb.boolean_options`.
  """

  default_format: ClassVar[dict[str, str]]
  """
  Class attribute. Access it on the class with `distutils.command.bdist_dumb.bdist_dumb.default_format`.
  """

  bdist_dir: Incomplete
  """
  Read `value.bdist_dir` on a `bdist_dumb` instance. The annotated type is `Incomplete`.
  """

  plat_name: Incomplete
  """
  Read `value.plat_name` on a `bdist_dumb` instance. The annotated type is `Incomplete`.
  """

  format: Incomplete
  """
  Read `value.format` on a `bdist_dumb` instance. The annotated type is `Incomplete`.
  """

  keep_temp: int
  """
  Read `value.keep_temp` on a `bdist_dumb` instance. The annotated type is `int`.
  """

  dist_dir: Incomplete
  """
  Read `value.dist_dir` on a `bdist_dumb` instance. The annotated type is `Incomplete`.
  """

  skip_build: Incomplete
  """
  Read `value.skip_build` on a `bdist_dumb` instance. The annotated type is `Incomplete`.
  """

  relative: int
  """
  Read `value.relative` on a `bdist_dumb` instance. The annotated type is `int`.
  """

  owner: Incomplete
  """
  Read `value.owner` on a `bdist_dumb` instance. The annotated type is `Incomplete`.
  """

  group: Incomplete
  """
  Read `value.group` on a `bdist_dumb` instance. The annotated type is `Incomplete`.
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
    Execute the `bdist_dumb` packaging command using its finalized options. Use `Distribution.run_command()` to arrange initialization.
    """
    ...
