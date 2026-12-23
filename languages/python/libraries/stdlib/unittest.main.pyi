"""
Unittest main program
"""

MAIN_EXAMPLES: str
"""
Reference `unittest.main.MAIN_EXAMPLES` by name instead of assuming a particular numeric value. Check availability with `hasattr(unittest.main, 'MAIN_EXAMPLES')` on other platforms.
"""

MODULE_EXAMPLES: str
"""
Reference `unittest.main.MODULE_EXAMPLES` by name instead of assuming a particular numeric value. Check availability with `hasattr(unittest.main, 'MODULE_EXAMPLES')` on other platforms.
"""

class TestProgram:
  """
  A command-line program that runs a set of tests; this is primarily for making test modules conveniently executable.
  """

  result: unittest.result.TestResult
  """
  Read `value.result` on a `TestProgram` instance. The annotated type is `unittest.result.TestResult`.
  """

  module: ModuleType | None
  """
  Read `value.module` on a `TestProgram` instance. Handle `None` before using the value.
  """

  verbosity: int
  """
  Read `value.verbosity` on a `TestProgram` instance. The annotated type is `int`.
  """

  failfast: bool | None
  """
  Read `value.failfast` on a `TestProgram` instance. Handle `None` before using the value.
  """

  catchbreak: bool | None
  """
  Read `value.catchbreak` on a `TestProgram` instance. Handle `None` before using the value.
  """

  buffer: bool | None
  """
  Read `value.buffer` on a `TestProgram` instance. Handle `None` before using the value.
  """

  progName: str | None
  """
  Read `value.progName` on a `TestProgram` instance. Handle `None` before using the value.
  """

  warnings: str | None
  """
  Read `value.warnings` on a `TestProgram` instance. Handle `None` before using the value.
  """

  testNamePatterns: list[str] | None
  """
  Read `value.testNamePatterns` on a `TestProgram` instance. Handle `None` before using the value.
  """

  durations: unittest.result._DurationsType | None
  """
  Read `value.durations` on a `TestProgram` instance. Handle `None` before using the value.
  """

  def usageExit(self, msg: Any=None) -> None:
    """
    Usage exit for `TestProgram`. For a `TestProgram` instance, call `obj.usageExit(msg)`.
    """
    ...

  def parseArgs(self, argv: list[str]) -> None:
    """
    Parse args for `TestProgram`.
    """
    ...

  def createTests(self, from_discovery: bool=False, Loader: unittest.loader.TestLoader | None=None) -> None:
    """
    Create tests for `TestProgram`.
    """
    ...

  def runTests(self) -> None:
    """
    Run tests using `TestProgram`. Use `main.TestProgram.runTests` from `unittest.main`.
    """
    ...

main: TestProgram
"""
Declared as `main = TestProgram`.
"""
