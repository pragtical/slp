"""
Running tests
"""

class TextTestResult:
  """
  A test result class that can print formatted text results to a stream.
  """

  descriptions: bool
  """
  Read `value.descriptions` on a `TextTestResult` instance. The annotated type is `bool`.
  """

  dots: bool
  """
  Read `value.dots` on a `TextTestResult` instance. The annotated type is `bool`.
  """

  separator1: str
  """
  Read `value.separator1` on a `TextTestResult` instance. The annotated type is `str`.
  """

  separator2: str
  """
  Read `value.separator2` on a `TextTestResult` instance. The annotated type is `str`.
  """

  showAll: bool
  """
  Read `value.showAll` on a `TextTestResult` instance. The annotated type is `bool`.
  """

  stream: _StreamT
  """
  Read `value.stream` on a `TextTestResult` instance. The annotated type is `_StreamT`.
  """

  durations: int | None
  """
  Read `value.durations` on a `TextTestResult` instance. Handle `None` before using the value.
  """

  def getDescription(self, test: unittest.case.TestCase) -> str:
    """
    Read description from `TextTestResult`.
    """
    ...

  def printErrorList(self, flavour: str, errors: Iterable[tuple[unittest.case.TestCase, str]]) -> None:
    """
    Display error list for `TextTestResult`.
    """
    ...

class TextTestRunner:
  """
  A test runner class that displays results in textual form.
  """

  resultclass: _ResultClassType
  """
  Read `value.resultclass` on a `TextTestRunner` instance. The annotated type is `_ResultClassType`.
  """

  stream: _WritelnDecorator
  """
  Read `value.stream` on a `TextTestRunner` instance. The annotated type is `_WritelnDecorator`.
  """

  descriptions: bool
  """
  Read `value.descriptions` on a `TextTestRunner` instance. The annotated type is `bool`.
  """

  verbosity: int
  """
  Read `value.verbosity` on a `TextTestRunner` instance. The annotated type is `int`.
  """

  failfast: bool
  """
  Read `value.failfast` on a `TextTestRunner` instance. The annotated type is `bool`.
  """

  buffer: bool
  """
  Read `value.buffer` on a `TextTestRunner` instance. The annotated type is `bool`.
  """

  warnings: _ActionKind | None
  """
  Read `value.warnings` on a `TextTestRunner` instance. Handle `None` before using the value.
  """

  tb_locals: bool
  """
  Read `value.tb_locals` on a `TextTestRunner` instance. The annotated type is `bool`.
  """

  durations: int | None
  """
  Read `value.durations` on a `TextTestRunner` instance. Handle `None` before using the value.
  """

  def run(self, test: unittest.suite.TestSuite | unittest.case.TestCase) -> TextTestResult:
    """
    Run the given test case or test suite.
    """
    ...
