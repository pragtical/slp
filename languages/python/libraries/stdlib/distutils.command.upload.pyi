"""
Use `import distutils.command.upload` to access upload support. Available for compatibility with earlier Python versions.
"""

class upload(PyPIRCCommand):
  """
  Extends `PyPIRCCommand` for upload. Use `initialize_options`, `finalize_options`, `run` and `upload_file` to work with an instance.
  """

  description: ClassVar[str]
  """
  Class attribute. Access it on the class with `distutils.command.upload.upload.description`.
  """

  username: str
  """
  Read `value.username` on a `upload` instance. The annotated type is `str`.
  """

  password: str
  """
  Read `value.password` on a `upload` instance. The annotated type is `str`.
  """

  show_response: int
  """
  Read `value.show_response` on a `upload` instance. The annotated type is `int`.
  """

  sign: bool
  """
  Read `value.sign` on a `upload` instance. The annotated type is `bool`.
  """

  identity: Incomplete
  """
  Read `value.identity` on a `upload` instance. The annotated type is `Incomplete`.
  """

  def initialize_options(self) -> None:
    """
    Set the initial values of this build command’s options before configuration files and command-line arguments are applied.
    """
    ...

  repository: Incomplete
  """
  Read `value.repository` on a `upload` instance. The annotated type is `Incomplete`.
  """

  realm: Incomplete
  """
  Read `value.realm` on a `upload` instance. The annotated type is `Incomplete`.
  """

  def finalize_options(self) -> None:
    """
    Validate the parsed options and fill in dependent defaults before running the build command.
    """
    ...

  def run(self) -> None:
    """
    Execute the `upload` packaging command using its finalized options. Use `Distribution.run_command()` to arrange initialization.
    """
    ...

  def upload_file(self, command: str, pyversion: str, filename: str) -> None:
    """
    Upload file for `upload`. For a `upload` instance, call `obj.upload_file(command, pyversion, filename)`.
    """
    ...
