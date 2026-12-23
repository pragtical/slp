"""
Removed in Python 3.12. Import `distutils.command.install_egg_info` for install egg info support. Its public interface includes `safe_name`, `safe_version` and `to_filename`.
"""

class install_egg_info(Command):
  """
  Install an .egg-info file for the package
  """

  description: ClassVar[str]
  """
  Class attribute. Access it on the class with `distutils.command.install_egg_info.install_egg_info.description`.
  """

  user_options: ClassVar[list[tuple[str, str, str]]]
  """
  Class attribute. Access it on the class with `distutils.command.install_egg_info.install_egg_info.user_options`.
  """

  install_dir: Incomplete
  """
  Read `value.install_dir` on a `install_egg_info` instance. The annotated type is `Incomplete`.
  """

  def initialize_options(self) -> None:
    """
    Set the initial values of this build command’s options before configuration files and command-line arguments are applied.
    """
    ...

  target: Incomplete
  """
  Read `value.target` on a `install_egg_info` instance. The annotated type is `Incomplete`.
  """

  outputs: Incomplete
  """
  Read `value.outputs` on a `install_egg_info` instance. The annotated type is `Incomplete`.
  """

  def finalize_options(self) -> None:
    """
    Validate the parsed options and fill in dependent defaults before running the build command.
    """
    ...

  def run(self) -> None:
    """
    Execute the `install_egg_info` packaging command using its finalized options. Use `Distribution.run_command()` to arrange initialization.
    """
    ...

  def get_outputs(self) -> list[str]:
    """
    Returns `self.outputs`.
    """
    ...

def safe_name(name) -> Any:
  """
  Convert an arbitrary string to a standard distribution name
  """
  ...

def safe_version(version) -> Any:
  """
  Convert an arbitrary string to a standard version string
  """
  ...

def to_filename(name) -> Any:
  """
  Convert a project or version name to its filename-escaped form
  """
  ...
