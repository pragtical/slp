"""
Removed in Python 3.12. Import `distutils.command.bdist_msi` for bdist msi support. Its public interface includes `PyDialog`.
"""

class PyDialog(Dialog):
  """
  Extends `Dialog` for py dialog. Use `title`, `back`, `cancel` and `next` to work with an instance.
  """

  def title(self, title) -> None:
    """
    Title using `PyDialog`. Supply `title` to select the input.
    """
    ...

  def back(self, title, next, name: str='Back', active: bool | Literal[0, 1]=1) -> Control:
    """
    Back using `PyDialog`. The result is returned as `Control`.
    """
    ...

  def cancel(self, title, next, name: str='Cancel', active: bool | Literal[0, 1]=1) -> Control:
    """
    Cancel using `PyDialog`. The result is returned as `Control`.
    """
    ...

  def next(self, title, next, name: str='Next', active: bool | Literal[0, 1]=1) -> Control:
    """
    Next using `PyDialog`. The result is returned as `Control`.
    """
    ...

  def xbutton(self, name, title, next, xpos) -> Control:
    """
    Xbutton using `PyDialog`. The result is returned as `Control`.
    """
    ...

class bdist_msi(Command):
  """
  Extends `Command` for bdist msi. Use `initialize_options`, `finalize_options`, `run` and `add_files` to work with an instance.
  """

  description: str
  """
  Read `value.description` on a `bdist_msi` instance. The annotated type is `str`.
  """

  user_options: ClassVar[list[tuple[str, str | None, str]]]
  """
  Read `value.user_options` on a `bdist_msi` instance. Handle `None` before using the value.
  """

  boolean_options: ClassVar[list[str]]
  """
  Class attribute. Access it on the class with `distutils.command.bdist_msi.bdist_msi.boolean_options`.
  """

  all_versions: Incomplete
  """
  Read `value.all_versions` on a `bdist_msi` instance. The annotated type is `Incomplete`.
  """

  other_version: str
  """
  Read `value.other_version` on a `bdist_msi` instance. The annotated type is `str`.
  """

  bdist_dir: Incomplete
  """
  Read `value.bdist_dir` on a `bdist_msi` instance. The annotated type is `Incomplete`.
  """

  plat_name: Incomplete
  """
  Read `value.plat_name` on a `bdist_msi` instance. The annotated type is `Incomplete`.
  """

  keep_temp: int
  """
  Read `value.keep_temp` on a `bdist_msi` instance. The annotated type is `int`.
  """

  no_target_compile: int
  """
  Read `value.no_target_compile` on a `bdist_msi` instance. The annotated type is `int`.
  """

  no_target_optimize: int
  """
  Read `value.no_target_optimize` on a `bdist_msi` instance. The annotated type is `int`.
  """

  target_version: Incomplete
  """
  Read `value.target_version` on a `bdist_msi` instance. The annotated type is `Incomplete`.
  """

  dist_dir: Incomplete
  """
  Read `value.dist_dir` on a `bdist_msi` instance. The annotated type is `Incomplete`.
  """

  skip_build: Incomplete
  """
  Read `value.skip_build` on a `bdist_msi` instance. The annotated type is `Incomplete`.
  """

  install_script: Incomplete
  """
  Read `value.install_script` on a `bdist_msi` instance. The annotated type is `Incomplete`.
  """

  pre_install_script: Incomplete
  """
  Read `value.pre_install_script` on a `bdist_msi` instance. The annotated type is `Incomplete`.
  """

  versions: Incomplete
  """
  Read `value.versions` on a `bdist_msi` instance. The annotated type is `Incomplete`.
  """

  def initialize_options(self) -> None:
    """
    Set the initial values of this build command’s options before configuration files and command-line arguments are applied.
    """
    ...

  install_script_key: Incomplete
  """
  Read `value.install_script_key` on a `bdist_msi` instance. The annotated type is `Incomplete`.
  """

  def finalize_options(self) -> None:
    """
    Validate the parsed options and fill in dependent defaults before running the build command.
    """
    ...

  db: Incomplete
  """
  Read `value.db` on a `bdist_msi` instance. The annotated type is `Incomplete`.
  """

  def run(self) -> None:
    """
    Execute the `bdist_msi` packaging command using its finalized options. Use `Distribution.run_command()` to arrange initialization.
    """
    ...

  def add_files(self) -> None:
    """
    Register files for `bdist_msi`.
    """
    ...

  def add_find_python(self) -> None:
    """
    Register find python for `bdist_msi`.
    """
    ...

  def add_scripts(self) -> None:
    """
    Register scripts for `bdist_msi`.
    """
    ...

  def add_ui(self) -> None:
    """
    Register UI for `bdist_msi`.
    """
    ...

  def get_installer_filename(self, fullname) -> Any:
    """
    Read installer filename from `bdist_msi`.
    """
    ...
