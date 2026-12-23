"""
Removed in Python 3.12. Import `distutils.command.bdist` for bdist support. Its public interface includes `show_formats`.
"""

def show_formats() -> None:
  """
  Print list of available formats (arguments to "--format" option).
  """
  ...

class bdist(Command):
  """
  Extends `Command` for bdist. Use `initialize_options`, `finalize_options` and `run` to work with an instance.
  """

  description: str
  """
  Read `value.description` on a `bdist` instance. The annotated type is `str`.
  """

  user_options: ClassVar[list[tuple[str, str | None, str]]]
  """
  Read `value.user_options` on a `bdist` instance. Handle `None` before using the value.
  """

  boolean_options: ClassVar[list[str]]
  """
  Class attribute. Access it on the class with `distutils.command.bdist.bdist.boolean_options`.
  """

  help_options: ClassVar[list[tuple[str, str | None, str, Callable[[], Unused]]]]
  """
  Read `value.help_options` on a `bdist` instance. Handle `None` before using the value.
  """

  no_format_option: ClassVar[tuple[str, ...]]
  """
  Class attribute. Access it on the class with `distutils.command.bdist.bdist.no_format_option`.
  """

  default_format: ClassVar[dict[str, str]]
  """
  Class attribute. Access it on the class with `distutils.command.bdist.bdist.default_format`.
  """

  format_commands: ClassVar[list[str]]
  """
  Class attribute. Access it on the class with `distutils.command.bdist.bdist.format_commands`.
  """

  format_command: ClassVar[dict[str, tuple[str, str]]]
  """
  Class attribute. Access it on the class with `distutils.command.bdist.bdist.format_command`.
  """

  bdist_base: Incomplete
  """
  Read `value.bdist_base` on a `bdist` instance. The annotated type is `Incomplete`.
  """

  plat_name: Incomplete
  """
  Read `value.plat_name` on a `bdist` instance. The annotated type is `Incomplete`.
  """

  formats: Incomplete
  """
  Read `value.formats` on a `bdist` instance. The annotated type is `Incomplete`.
  """

  dist_dir: Incomplete
  """
  Read `value.dist_dir` on a `bdist` instance. The annotated type is `Incomplete`.
  """

  skip_build: int
  """
  Read `value.skip_build` on a `bdist` instance. The annotated type is `int`.
  """

  group: Incomplete
  """
  Read `value.group` on a `bdist` instance. The annotated type is `Incomplete`.
  """

  owner: Incomplete
  """
  Read `value.owner` on a `bdist` instance. The annotated type is `Incomplete`.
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
    Execute the `bdist` packaging command using its finalized options. Use `Distribution.run_command()` to arrange initialization.
    """
    ...
