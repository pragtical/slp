"""
Use `import distutils.command.register` to access register support. Available for compatibility with earlier Python versions.
"""

class register(PyPIRCCommand):
  """
  Extends `PyPIRCCommand` for register. Use `initialize_options`, `finalize_options`, `run` and `check_metadata` to work with an instance.
  """

  description: str
  """
  Read `value.description` on a `register` instance. The annotated type is `str`.
  """

  sub_commands: ClassVar[list[tuple[str, Callable[[Any], bool] | None]]]
  """
  Read `value.sub_commands` on a `register` instance. Handle `None` before using the value.
  """

  list_classifiers: int
  """
  Read `value.list_classifiers` on a `register` instance. The annotated type is `int`.
  """

  strict: int
  """
  Read `value.strict` on a `register` instance. The annotated type is `int`.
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
    Execute the `register` packaging command using its finalized options. Use `Distribution.run_command()` to arrange initialization.
    """
    ...

  def check_metadata(self) -> None:
    """
    Legacy packaging command that validates distribution metadata before publishing. The `distutils` package was removed in Python 3.12.
    """
    ...

  def classifiers(self) -> None:
    """
    Fetch the list of classifiers from the server.
    """
    ...

  def verify_metadata(self) -> None:
    """
    Send the metadata to the package index server to be checked.
    """
    ...

  def send_metadata(self) -> None:
    """
    Send the metadata to the package index server.
    """
    ...

  def build_post_data(self, action) -> Any:
    """
    Build post data for `register`.
    """
    ...

  def post_to_server(self, data, auth=None) -> Any:
    """
    Post a query to the server, and return a string response.
    """
    ...
