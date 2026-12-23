"""
Removed in Python 3.12. Import `distutils.config` for config support. Its public interface includes `PyPIRCCommand`.
"""

DEFAULT_PYPIRC: str
"""
Reference `distutils.config.DEFAULT_PYPIRC` by name instead of assuming a particular numeric value. Check availability with `hasattr(distutils.config, 'DEFAULT_PYPIRC')` on other platforms.
"""

class PyPIRCCommand(Command):
  """
  Base command that knows how to handle the .pypirc file
  """

  DEFAULT_REPOSITORY: ClassVar[str]
  """
  Class attribute. Access it on the class with `distutils.config.PyPIRCCommand.DEFAULT_REPOSITORY`.
  """

  DEFAULT_REALM: ClassVar[str]
  """
  Class attribute. Access it on the class with `distutils.config.PyPIRCCommand.DEFAULT_REALM`.
  """

  repository: None
  """
  Read `value.repository` on a `PyPIRCCommand` instance. Handle `None` before using the value.
  """

  realm: None
  """
  Read `value.realm` on a `PyPIRCCommand` instance. Handle `None` before using the value.
  """

  user_options: ClassVar[list[tuple[str, str | None, str]]]
  """
  Read `value.user_options` on a `PyPIRCCommand` instance. Handle `None` before using the value.
  """

  boolean_options: ClassVar[list[str]]
  """
  Class attribute. Access it on the class with `distutils.config.PyPIRCCommand.boolean_options`.
  """

  def initialize_options(self) -> None:
    """
    Initialize options.
    """
    ...

  def finalize_options(self) -> None:
    """
    Finalizes options.
    """
    ...

  def run(self) -> None:
    """
    Execute the `config` packaging command using its finalized options. Use `Distribution.run_command()` to arrange initialization.
    """
    ...
