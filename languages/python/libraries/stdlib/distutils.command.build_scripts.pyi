"""
Removed in Python 3.12. Import `distutils.command.build_scripts` for build scripts support. Its public interface includes `build_scripts_2to3`.
"""

first_line_re: Incomplete
"""
Access `distutils.command.build_scripts.first_line_re` as a `Incomplete` value after importing `distutils.command.build_scripts`.
"""

class build_scripts(Command):
  """
  Extends `Command` for build scripts. Use `initialize_options`, `finalize_options`, `get_source_files` and `run` to work with an instance.
  """

  description: str
  """
  Read `value.description` on a `build_scripts` instance. The annotated type is `str`.
  """

  user_options: ClassVar[list[tuple[str, str, str]]]
  """
  Class attribute. Access it on the class with `distutils.command.build_scripts.build_scripts.user_options`.
  """

  boolean_options: ClassVar[list[str]]
  """
  Class attribute. Access it on the class with `distutils.command.build_scripts.build_scripts.boolean_options`.
  """

  build_dir: Incomplete
  """
  Read `value.build_dir` on a `build_scripts` instance. The annotated type is `Incomplete`.
  """

  scripts: Incomplete
  """
  Read `value.scripts` on a `build_scripts` instance. The annotated type is `Incomplete`.
  """

  force: Incomplete
  """
  Read `value.force` on a `build_scripts` instance. The annotated type is `Incomplete`.
  """

  executable: Incomplete
  """
  Read `value.executable` on a `build_scripts` instance. The annotated type is `Incomplete`.
  """

  outfiles: Incomplete
  """
  Read `value.outfiles` on a `build_scripts` instance. The annotated type is `Incomplete`.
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

  def get_source_files(self) -> Any:
    """
    Returns `self.scripts`.
    """
    ...

  def run(self) -> None:
    """
    Execute the `build_scripts` packaging command using its finalized options. Use `Distribution.run_command()` to arrange initialization.
    """
    ...

  def copy_scripts(self) -> Any:
    """
    Copy each script listed in 'self.scripts'; if it's marked as a Python script in the Unix way (first line matches 'first_line_re', ie. starts with "\\#!" and contains "python"), then adjust the first line to refer to the current Python interpreter as we copy.
    """
    ...

class build_scripts_2to3(build_scripts, Mixin2to3):
  """
  Extends `build_scripts, Mixin2to3` for build scripts 2to3. Use `copy_scripts` to work with an instance.
  """

  def copy_scripts(self) -> Any:
    """
    Copy each script listed in 'self.scripts'; if it's marked as a Python script in the Unix way (first line matches 'first_line_re', ie. starts with "\\#!" and contains "python"), then adjust the first line to refer to the current Python interpreter as we copy.
    """
    ...

class Mixin2to3:
  """
  Use `distutils.command.build_scripts.Mixin2to3` in annotations or in `isinstance(value, distutils.command.build_scripts.Mixin2to3)` for runtime classes.
  """

  fixer_names: Iterable[str] | None
  """
  Read `value.fixer_names` on a `Mixin2to3` instance. Handle `None` before using the value.
  """

  options: Mapping[str, Any] | None
  """
  Read `value.options` on a `Mixin2to3` instance. Handle `None` before using the value.
  """

  explicit: Container[str] | None
  """
  Read `value.explicit` on a `Mixin2to3` instance. Handle `None` before using the value.
  """

  def run_2to3(self, files: Iterable[str]) -> None:
    """
    Call `obj.run_2to3(files)` on a `Mixin2to3` instance. The operation returns no value.
    """
    ...
