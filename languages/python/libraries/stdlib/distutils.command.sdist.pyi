"""
Removed in Python 3.12. Import `distutils.command.sdist` for sdist support. Its public interface includes `show_formats`.
"""

def show_formats() -> None:
  """
  Print all possible values for the 'formats' option (used by the "--help-formats" command-line option).
  """
  ...

class sdist(Command):
  """
  Extends `Command` for sdist. Use `checking_metadata`, `initialize_options`, `finalize_options` and `run` to work with an instance.
  """

  description: str
  """
  Read `value.description` on a `sdist` instance. The annotated type is `str`.
  """

  def checking_metadata(self) -> Any:
    """
    Callable used for the check sub-command.
    """
    ...

  user_options: ClassVar[list[tuple[str, str | None, str]]]
  """
  Read `value.user_options` on a `sdist` instance. Handle `None` before using the value.
  """

  boolean_options: ClassVar[list[str]]
  """
  Class attribute. Access it on the class with `distutils.command.sdist.sdist.boolean_options`.
  """

  help_options: ClassVar[list[tuple[str, str | None, str, Callable[[], Unused]]]]
  """
  Read `value.help_options` on a `sdist` instance. Handle `None` before using the value.
  """

  negative_opt: ClassVar[dict[str, str]]
  """
  Class attribute. Access it on the class with `distutils.command.sdist.sdist.negative_opt`.
  """

  sub_commands: ClassVar[list[tuple[str, Callable[[Any], bool] | None]]]
  """
  Read `value.sub_commands` on a `sdist` instance. Handle `None` before using the value.
  """

  READMES: ClassVar[tuple[str, ...]]
  """
  Class attribute. Access it on the class with `distutils.command.sdist.sdist.READMES`.
  """

  template: Incomplete
  """
  Read `value.template` on a `sdist` instance. The annotated type is `Incomplete`.
  """

  manifest: Incomplete
  """
  Read `value.manifest` on a `sdist` instance. The annotated type is `Incomplete`.
  """

  use_defaults: int
  """
  Read `value.use_defaults` on a `sdist` instance. The annotated type is `int`.
  """

  prune: int
  """
  Read `value.prune` on a `sdist` instance. The annotated type is `int`.
  """

  manifest_only: int
  """
  Read `value.manifest_only` on a `sdist` instance. The annotated type is `int`.
  """

  force_manifest: int
  """
  Read `value.force_manifest` on a `sdist` instance. The annotated type is `int`.
  """

  formats: Incomplete
  """
  Read `value.formats` on a `sdist` instance. The annotated type is `Incomplete`.
  """

  keep_temp: int
  """
  Read `value.keep_temp` on a `sdist` instance. The annotated type is `int`.
  """

  dist_dir: Incomplete
  """
  Read `value.dist_dir` on a `sdist` instance. The annotated type is `Incomplete`.
  """

  archive_files: Incomplete
  """
  Read `value.archive_files` on a `sdist` instance. The annotated type is `Incomplete`.
  """

  metadata_check: int
  """
  Read `value.metadata_check` on a `sdist` instance. The annotated type is `int`.
  """

  owner: Incomplete
  """
  Read `value.owner` on a `sdist` instance. The annotated type is `Incomplete`.
  """

  group: Incomplete
  """
  Read `value.group` on a `sdist` instance. The annotated type is `Incomplete`.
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

  filelist: Incomplete
  """
  Read `value.filelist` on a `sdist` instance. The annotated type is `Incomplete`.
  """

  def run(self) -> None:
    """
    Execute the `sdist` packaging command using its finalized options. Use `Distribution.run_command()` to arrange initialization.
    """
    ...

  def check_metadata(self) -> None:
    """
    Legacy packaging command that validates distribution metadata before publishing. The `distutils` package was removed in Python 3.12.
    """
    ...

  def get_file_list(self) -> None:
    """
    Figure out the list of files to include in the source distribution, and put it in 'self.filelist'. This might involve reading the manifest template (and writing the manifest), or just reading the manifest, or just using the default file set -- it all depends on the user's options.
    """
    ...

  def add_defaults(self) -> None:
    """
    Add all the default files to self.filelist: - README or README.txt - setup.py - test/test*.py - all pure Python modules mentioned in setup script - all files pointed by package_data (build_py) - all files defined in data_files. - all files defined as scripts.
    """
    ...

  def read_template(self) -> None:
    """
    Read and parse manifest template file named by self.template.
    """
    ...

  def prune_file_list(self) -> None:
    """
    Prune off branches that might slip into the file list as created by 'read_template()', but really don't belong there: * the build tree (typically "build") * the release tree itself (only an issue if we ran "sdist" previously with --keep-temp, or it aborted) * any RCS, CVS, .svn, .hg, .git, .bzr, _darcs directories
    """
    ...

  def write_manifest(self) -> None:
    """
    Write the file list in 'self.filelist' (presumably as filled in by 'add_defaults()' and 'read_template()') to the manifest file named by 'self.manifest'.
    """
    ...

  def read_manifest(self) -> None:
    """
    Read the manifest file (named by 'self.manifest') and use it to fill in 'self.filelist', the list of files to include in the source distribution.
    """
    ...

  def make_release_tree(self, base_dir, files) -> None:
    """
    Create the directory tree that will become the source distribution archive. All directories implied by the filenames in 'files' are created under 'base_dir', and then we hard link or copy (if hard linking is unavailable) those files into place. Essentially, this duplicates the developer's source tree, but in a directory named after the distribution, containing only the files to be distributed.
    """
    ...

  def make_distribution(self) -> None:
    """
    Create the source distribution(s). First, we create the release tree with 'make_release_tree()'; then, we create all required archive files (according to 'self.formats') from the release tree. Finally, we clean up by blowing away the release tree (unless 'self.keep_temp' is true). The list of archive files created is stored so it can be retrieved later by 'get_archive_files()'.
    """
    ...

  def get_archive_files(self) -> Any:
    """
    Return the list of archive files created when the command was run, or None if the command hasn't run yet.
    """
    ...
