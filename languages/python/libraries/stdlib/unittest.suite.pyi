"""
Import `unittest.suite` for suite support. Its public interface includes `BaseTestSuite` and `TestSuite`.
"""

class BaseTestSuite:
  """
  A simple test suite that doesn't provide class or module shared fixtures.
  """

  def addTest(self, test: _TestType) -> None:
    """
    Register test for `BaseTestSuite`.
    """
    ...

  def addTests(self, tests: Iterable[_TestType]) -> None:
    """
    Register tests for `BaseTestSuite`.
    """
    ...

  def run(self, result: unittest.result.TestResult) -> unittest.result.TestResult:
    """
    Execute the operation configured on `BaseTestSuite`.
    """
    ...

  def debug(self) -> None:
    """
    Run the tests without collecting errors in a TestResult
    """
    ...

  def countTestCases(self) -> int:
    """
    Return the number of individual test cases represented by this object for progress reporting.
    """
    ...

class TestSuite(BaseTestSuite):
  """
  A test suite is a composite test consisting of a number of TestCases.
  """

  def run(self, result: unittest.result.TestResult, debug: bool=False) -> unittest.result.TestResult:
    """
    Execute the operation configured on `TestSuite`.
    """
    ...
