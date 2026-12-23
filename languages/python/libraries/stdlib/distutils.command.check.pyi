"""
Removed in Python 3.12. Import `distutils.command.check` for check support. Its public interface includes `SilentReporter`.
"""

class SilentReporter(_Reporter):
  """
  Extends `_Reporter` for silent reporter. Use `system_message` to work with an instance.
  """

  messages: Incomplete
  """
  Read `value.messages` on a `SilentReporter` instance. The annotated type is `Incomplete`.
  """

  def system_message(self, level, message, *children, **kwargs) -> Any:
    """
    System message using `SilentReporter`. Use `check.SilentReporter.system_message` from `distutils.command.check`.
    """
    ...

HAS_DOCUTILS: bool
"""
Reference `distutils.command.check.HAS_DOCUTILS` by name instead of assuming a particular numeric value. Check availability with `hasattr(distutils.command.check, 'HAS_DOCUTILS')` on other platforms.
"""

class check(Command):
  """
  This command checks the meta-data of the package.
  """

  description: str
  """
  Read `value.description` on a `check` instance. The annotated type is `str`.
  """

  user_options: ClassVar[list[tuple[str, str, str]]]
  """
  Class attribute. Access it on the class with `distutils.command.check.check.user_options`.
  """

  boolean_options: ClassVar[list[str]]
  """
  Class attribute. Access it on the class with `distutils.command.check.check.boolean_options`.
  """

  restructuredtext: int
  """
  Read `value.restructuredtext` on a `check` instance. The annotated type is `int`.
  """

  metadata: int
  """
  Read `value.metadata` on a `check` instance. The annotated type is `int`.
  """

  strict: int
  """
  Read `value.strict` on a `check` instance. The annotated type is `int`.
  """

  def initialize_options(self) -> None:
    """
    Sets default values for options.
    """
    ...

  def finalize_options(self) -> None:
    """
    Validate the parsed options and fill in dependent defaults before running the build command.
    """
    ...

  def warn(self, msg) -> Any:
    """
    Counts the number of warnings that occurs.
    """
    ...

  def run(self) -> None:
    """
    Runs the command.
    """
    ...

  def check_metadata(self) -> None:
    """
    Legacy packaging command that validates distribution metadata before publishing. The `distutils` package was removed in Python 3.12.
    """
    ...

  def check_restructuredtext(self) -> None:
    """
    Checks if the long string fields are reST-compliant.
    """
    ...
