"""
Test result object
"""

STDOUT_LINE: str
"""
Reference `unittest.result.STDOUT_LINE` by name instead of assuming a particular numeric value. Check availability with `hasattr(unittest.result, 'STDOUT_LINE')` on other platforms.
"""

STDERR_LINE: str
"""
Reference `unittest.result.STDERR_LINE` by name instead of assuming a particular numeric value. Check availability with `hasattr(unittest.result, 'STDERR_LINE')` on other platforms.
"""

def failfast(method: _F) -> _F:
  """
  Failfast for `result`. For a `result` instance, call `obj.failfast(method)`.
  """
  ...

class TestResult:
  """
  Holder for test result information.
  """

  errors: list[tuple[unittest.case.TestCase, str]]
  """
  A list containing 2-tuples of `TestCase` instances and strings holding formatted tracebacks. Each tuple represents a test which raised an unexpected exception.
  """

  failures: list[tuple[unittest.case.TestCase, str]]
  """
  Read `value.failures` on a `TestResult` instance. The annotated type is `list[tuple[unittest.case.TestCase, str]]`.
  """

  skipped: list[tuple[unittest.case.TestCase, str]]
  """
  A list containing 2-tuples of `TestCase` instances and strings holding the reason for skipping the test.
  """

  expectedFailures: list[tuple[unittest.case.TestCase, str]]
  """
  A list containing 2-tuples of `TestCase` instances and strings holding formatted tracebacks.  Each tuple represents an expected failure or error of the test case.
  """

  unexpectedSuccesses: list[unittest.case.TestCase]
  """
  A list containing `TestCase` instances that were marked as expected failures, but succeeded.
  """

  shouldStop: bool
  """
  Set to `True` when the execution of tests should stop by `stop`.
  """

  testsRun: int
  """
  The total number of tests run so far.
  """

  buffer: bool
  """
  If set to true, `sys.stdout` and `sys.stderr` will be buffered in between
  """

  failfast: bool
  """
  If set to true `stop` will be called on the first failure or error, halting the test run.
  """

  tb_locals: bool
  """
  If set to true then local variables will be shown in tracebacks.
  """

  collectedDurations: _DurationsType
  """
  A list containing 2-tuples of test case names and floats representing the elapsed time of each test which was run.
  """

  def printErrors(self) -> None:
    """
    Called by TestRunner after test run
    """
    ...

  def wasSuccessful(self) -> bool:
    """
    Tells whether or not this result was a success.
    """
    ...

  def stop(self) -> None:
    """
    Indicates that the tests should be aborted.
    """
    ...

  def startTest(self, test: unittest.case.TestCase) -> None:
    """
    Called when the given test is about to be run
    """
    ...

  def stopTest(self, test: unittest.case.TestCase) -> None:
    """
    Called when the given test has been run
    """
    ...

  def startTestRun(self) -> None:
    """
    Called once before any tests are executed.
    """
    ...

  def stopTestRun(self) -> None:
    """
    Called once after all tests are executed.
    """
    ...

  def addError(self, test: unittest.case.TestCase, err: OptExcInfo) -> None:
    """
    Called when an error has occurred. 'err' is a tuple of values as returned by sys.exc_info().
    """
    ...

  def addFailure(self, test: unittest.case.TestCase, err: OptExcInfo) -> None:
    """
    Called when an error has occurred. 'err' is a tuple of values as returned by sys.exc_info().
    """
    ...

  def addSuccess(self, test: unittest.case.TestCase) -> None:
    """
    Called when a test has completed successfully
    """
    ...

  def addSkip(self, test: unittest.case.TestCase, reason: str) -> None:
    """
    Called when a test is skipped.
    """
    ...

  def addExpectedFailure(self, test: unittest.case.TestCase, err: OptExcInfo) -> None:
    """
    Called when an expected failure/error occurred.
    """
    ...

  def addUnexpectedSuccess(self, test: unittest.case.TestCase) -> None:
    """
    Called when a test was expected to fail, but succeed.
    """
    ...

  def addSubTest(self, test: unittest.case.TestCase, subtest: unittest.case.TestCase, err: OptExcInfo | None) -> None:
    """
    Called at the end of a subtest. 'err' is None if the subtest ended successfully, otherwise it's a tuple of values as returned by sys.exc_info().
    """
    ...

  def addDuration(self, test: unittest.case.TestCase, elapsed: float) -> None:
    """
    Called when a test finished to run, regardless of its outcome. *test* is the test case corresponding to the test method. *elapsed* is the time represented in seconds, and it includes the execution of cleanup functions.
    """
    ...
