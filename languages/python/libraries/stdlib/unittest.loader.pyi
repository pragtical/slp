"""
Loading unittests.
"""

VALID_MODULE_NAME: Pattern[str]
"""
Reference `unittest.loader.VALID_MODULE_NAME` by name instead of assuming a particular numeric value. Check availability with `hasattr(unittest.loader, 'VALID_MODULE_NAME')` on other platforms.
"""

class TestLoader:
  """
  This class is responsible for loading tests according to various criteria and returning them wrapped in a TestSuite
  """

  errors: list[type[BaseException]]
  """
  A list of the non-fatal errors encountered while loading tests. Not reset by the loader at any point. Fatal errors are signalled by the relevant method raising an exception to the caller. Non-fatal errors are also indicated by a synthetic test that will raise the original error when run.
  """

  testMethodPrefix: str
  """
  String giving the prefix of method names which will be interpreted as test methods.  The default value is `'test'`.
  """

  sortTestMethodsUsing: _SortComparisonMethod
  """
  Function to be used to compare method names when sorting them in
  """

  testNamePatterns: list[str] | None
  """
  List of Unix shell-style wildcard test name patterns that test methods have to match to be included in test suites (see `-k` option).
  """

  suiteClass: _SuiteClass
  """
  Callable object that constructs a test suite from a list of tests. No methods on the resulting object are needed.  The default value is the
  """

  def loadTestsFromTestCase(self, testCaseClass: type[unittest.case.TestCase]) -> unittest.suite.TestSuite:
    """
    Return a suite of all test cases contained in testCaseClass
    """
    ...

  def loadTestsFromModule(self, module: ModuleType, *, pattern: str | None=None) -> unittest.suite.TestSuite:
    """
    Return a suite of all test cases contained in the given module
    """
    ...

  def loadTestsFromModule(self, module: ModuleType, *args: Any, pattern: str | None=None) -> unittest.suite.TestSuite:
    """
    Return a suite of all test cases contained in the given module
    """
    ...

  def loadTestsFromName(self, name: str, module: ModuleType | None=None) -> unittest.suite.TestSuite:
    """
    Return a suite of all test cases given a string specifier.
    """
    ...

  def loadTestsFromNames(self, names: Sequence[str], module: ModuleType | None=None) -> unittest.suite.TestSuite:
    """
    Return a suite of all test cases found using the given sequence of string specifiers. See 'loadTestsFromName()'.
    """
    ...

  def getTestCaseNames(self, testCaseClass: type[unittest.case.TestCase]) -> Sequence[str]:
    """
    Return a sorted sequence of method names found within testCaseClass
    """
    ...

  def discover(self, start_dir: str, pattern: str='test*.py', top_level_dir: str | None=None) -> unittest.suite.TestSuite:
    """
    Find and return all test modules from the specified start directory, recursing into subdirectories to find them and return all tests found within them. Only test files that match the pattern will be loaded. (Using shell style pattern matching.)
    """
    ...

defaultTestLoader: TestLoader
"""
Instance of the `TestLoader` class intended to be shared.  If no customization of the `TestLoader` is needed, this instance can be used instead of repeatedly creating new instances.
"""

def getTestCaseNames(testCaseClass: type[unittest.case.TestCase], prefix: str, sortUsing: _SortComparisonMethod=..., testNamePatterns: list[str] | None=None) -> Sequence[str]:
  """
  Read test case names from `loader`.
  """
  ...

def makeSuite(testCaseClass: type[unittest.case.TestCase], prefix: str='test', sortUsing: _SortComparisonMethod=..., suiteClass: _SuiteClass=...) -> unittest.suite.TestSuite:
  """
  Create suite for `loader`.
  """
  ...

def findTestCases(module: ModuleType, prefix: str='test', sortUsing: _SortComparisonMethod=..., suiteClass: _SuiteClass=...) -> unittest.suite.TestSuite:
  """
  Locate test cases for `loader`.
  """
  ...
