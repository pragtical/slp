"""
Use `import distutils.command.bdist_rpm` to access bdist rpm support. Available for compatibility with earlier Python versions.
"""

class bdist_rpm(Command):
  """
  Extends `Command` for bdist rpm. Use `initialize_options`, `finalize_options`, `finalize_package_data` and `run` to work with an instance.
  """

  description: str
  """
  Read `value.description` on a `bdist_rpm` instance. The annotated type is `str`.
  """

  user_options: ClassVar[list[tuple[str, str | None, str]]]
  """
  Read `value.user_options` on a `bdist_rpm` instance. Handle `None` before using the value.
  """

  boolean_options: ClassVar[list[str]]
  """
  Class attribute. Access it on the class with `distutils.command.bdist_rpm.bdist_rpm.boolean_options`.
  """

  negative_opt: ClassVar[dict[str, str]]
  """
  Class attribute. Access it on the class with `distutils.command.bdist_rpm.bdist_rpm.negative_opt`.
  """

  bdist_base: Incomplete
  """
  Read `value.bdist_base` on a `bdist_rpm` instance. The annotated type is `Incomplete`.
  """

  rpm_base: Incomplete
  """
  Read `value.rpm_base` on a `bdist_rpm` instance. The annotated type is `Incomplete`.
  """

  dist_dir: Incomplete
  """
  Read `value.dist_dir` on a `bdist_rpm` instance. The annotated type is `Incomplete`.
  """

  python: Incomplete
  """
  Read `value.python` on a `bdist_rpm` instance. The annotated type is `Incomplete`.
  """

  fix_python: Incomplete
  """
  Read `value.fix_python` on a `bdist_rpm` instance. The annotated type is `Incomplete`.
  """

  spec_only: Incomplete
  """
  Read `value.spec_only` on a `bdist_rpm` instance. The annotated type is `Incomplete`.
  """

  binary_only: Incomplete
  """
  Read `value.binary_only` on a `bdist_rpm` instance. The annotated type is `Incomplete`.
  """

  source_only: Incomplete
  """
  Read `value.source_only` on a `bdist_rpm` instance. The annotated type is `Incomplete`.
  """

  use_bzip2: Incomplete
  """
  Read `value.use_bzip2` on a `bdist_rpm` instance. The annotated type is `Incomplete`.
  """

  distribution_name: Incomplete
  """
  Read `value.distribution_name` on a `bdist_rpm` instance. The annotated type is `Incomplete`.
  """

  group: Incomplete
  """
  Read `value.group` on a `bdist_rpm` instance. The annotated type is `Incomplete`.
  """

  release: Incomplete
  """
  Read `value.release` on a `bdist_rpm` instance. The annotated type is `Incomplete`.
  """

  serial: Incomplete
  """
  Read `value.serial` on a `bdist_rpm` instance. The annotated type is `Incomplete`.
  """

  vendor: Incomplete
  """
  Read `value.vendor` on a `bdist_rpm` instance. The annotated type is `Incomplete`.
  """

  packager: Incomplete
  """
  Read `value.packager` on a `bdist_rpm` instance. The annotated type is `Incomplete`.
  """

  doc_files: Incomplete
  """
  Read `value.doc_files` on a `bdist_rpm` instance. The annotated type is `Incomplete`.
  """

  changelog: Incomplete
  """
  Read `value.changelog` on a `bdist_rpm` instance. The annotated type is `Incomplete`.
  """

  icon: Incomplete
  """
  Read `value.icon` on a `bdist_rpm` instance. The annotated type is `Incomplete`.
  """

  prep_script: Incomplete
  """
  Read `value.prep_script` on a `bdist_rpm` instance. The annotated type is `Incomplete`.
  """

  build_script: Incomplete
  """
  Read `value.build_script` on a `bdist_rpm` instance. The annotated type is `Incomplete`.
  """

  install_script: Incomplete
  """
  Read `value.install_script` on a `bdist_rpm` instance. The annotated type is `Incomplete`.
  """

  clean_script: Incomplete
  """
  Read `value.clean_script` on a `bdist_rpm` instance. The annotated type is `Incomplete`.
  """

  verify_script: Incomplete
  """
  Read `value.verify_script` on a `bdist_rpm` instance. The annotated type is `Incomplete`.
  """

  pre_install: Incomplete
  """
  Read `value.pre_install` on a `bdist_rpm` instance. The annotated type is `Incomplete`.
  """

  post_install: Incomplete
  """
  Read `value.post_install` on a `bdist_rpm` instance. The annotated type is `Incomplete`.
  """

  pre_uninstall: Incomplete
  """
  Read `value.pre_uninstall` on a `bdist_rpm` instance. The annotated type is `Incomplete`.
  """

  post_uninstall: Incomplete
  """
  Read `value.post_uninstall` on a `bdist_rpm` instance. The annotated type is `Incomplete`.
  """

  prep: Incomplete
  """
  Read `value.prep` on a `bdist_rpm` instance. The annotated type is `Incomplete`.
  """

  provides: Incomplete
  """
  Read `value.provides` on a `bdist_rpm` instance. The annotated type is `Incomplete`.
  """

  requires: Incomplete
  """
  Read `value.requires` on a `bdist_rpm` instance. The annotated type is `Incomplete`.
  """

  conflicts: Incomplete
  """
  Read `value.conflicts` on a `bdist_rpm` instance. The annotated type is `Incomplete`.
  """

  build_requires: Incomplete
  """
  Read `value.build_requires` on a `bdist_rpm` instance. The annotated type is `Incomplete`.
  """

  obsoletes: Incomplete
  """
  Read `value.obsoletes` on a `bdist_rpm` instance. The annotated type is `Incomplete`.
  """

  keep_temp: int
  """
  Read `value.keep_temp` on a `bdist_rpm` instance. The annotated type is `int`.
  """

  use_rpm_opt_flags: int
  """
  Read `value.use_rpm_opt_flags` on a `bdist_rpm` instance. The annotated type is `int`.
  """

  rpm3_mode: int
  """
  Read `value.rpm3_mode` on a `bdist_rpm` instance. The annotated type is `int`.
  """

  no_autoreq: int
  """
  Read `value.no_autoreq` on a `bdist_rpm` instance. The annotated type is `int`.
  """

  force_arch: Incomplete
  """
  Read `value.force_arch` on a `bdist_rpm` instance. The annotated type is `Incomplete`.
  """

  quiet: int
  """
  Read `value.quiet` on a `bdist_rpm` instance. The annotated type is `int`.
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

  def finalize_package_data(self) -> None:
    """
    Finalize package data using `bdist_rpm`. Use `bdist_rpm.bdist_rpm.finalize_package_data` from `distutils.command.bdist_rpm`.
    """
    ...

  def run(self) -> None:
    """
    Execute the `bdist_rpm` packaging command using its finalized options. Use `Distribution.run_command()` to arrange initialization.
    """
    ...
