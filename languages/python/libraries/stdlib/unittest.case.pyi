"""
Test case implementation
"""

DIFF_OMITTED: str
"""
Reference `unittest.case.DIFF_OMITTED` by name instead of assuming a particular numeric value. Check availability with `hasattr(unittest.case, 'DIFF_OMITTED')` on other platforms.
"""

def addModuleCleanup(function: Callable[_P, object], /, *args: _P.args, **kwargs: _P.kwargs) -> None:
  """
  Same as addCleanup, except the cleanup items are called even if setUpModule fails (unlike tearDownModule).
  """
  ...

def doModuleCleanups() -> None:
  """
  Execute all module cleanup functions. Normally called for you after tearDownModule.
  """
  ...

def enterModuleContext(cm: AbstractContextManager[_T]) -> _T:
  """
  Same as enterContext, but module-wide.
  """
  ...

def expectedFailure(test_item: _FT) -> _FT:
  """
  Mark a test as an expected failure. If it completes successfully, the runner reports an unexpected success.
  """
  ...

def skip(reason: str) -> Callable[[_FT], _FT]:
  """
  Unconditionally skip a test.
  """
  ...

def skipIf(condition: object, reason: str) -> Callable[[_FT], _FT]:
  """
  Skip a test if the condition is true.
  """
  ...

def skipUnless(condition: object, reason: str) -> Callable[[_FT], _FT]:
  """
  Skip a test unless the condition is true.
  """
  ...

class SkipTest(Exception):
  """
  Raise this exception in a test to skip it.
  """

class TestCase:
  """
  A class whose instances are single test cases.
  """

  failureException: type[BaseException]
  """
  This class attribute gives the exception raised by the test method.  If a test framework needs to use a specialized exception, possibly to carry additional information, it must subclass this exception in order to "play fair" with the framework.  The initial value of this attribute is
  """

  longMessage: bool
  """
  This class attribute determines what happens when a custom failure message is passed as the msg argument to an assertXYY call that fails. `True` is the default value. In this case, the custom message is appended to the end of the standard failure message. When set to `False`, the custom message replaces the standard message.
  """

  maxDiff: int | None
  """
  This attribute controls the maximum length of diffs output by assert methods that report diffs on failure. It defaults to 80*8 characters. Assert methods affected by this attribute are
  """

  def setUp(self) -> None:
    """
    Hook method for setting up the test fixture before exercising it.
    """
    ...

  def tearDown(self) -> None:
    """
    Hook method for deconstructing the test fixture after testing it.
    """
    ...

  def setUpClass(self) -> None:
    """
    Hook method for setting up class fixture before running tests in the class.
    """
    ...

  def tearDownClass(self) -> None:
    """
    Hook method for deconstructing the class fixture after running all tests in the class.
    """
    ...

  def run(self, result: unittest.result.TestResult | None=None) -> unittest.result.TestResult | None:
    """
    Execute the operation configured on `TestCase`.
    """
    ...

  def skipTest(self, reason: Any) -> NoReturn:
    """
    Skip this test.
    """
    ...

  def subTest(self, msg: Any=..., **params: Any) -> AbstractContextManager[None]:
    """
    Return a context manager that will return the enclosed block of code in a subtest identified by the optional message and keyword parameters. A failure in the subtest marks the test case as failed but resumes execution at the end of the enclosed block, allowing further test code to be executed.
    """
    ...

  def debug(self) -> None:
    """
    Run the test without collecting errors in a TestResult
    """
    ...

  def assertEqual(self, first: Any, second: Any, msg: Any=None) -> None:
    """
    Fail if the two objects are unequal as determined by the '==' operator.
    """
    ...

  def assertNotEqual(self, first: Any, second: Any, msg: Any=None) -> None:
    """
    Fail if the two objects are equal as determined by the '!=' operator.
    """
    ...

  def assertTrue(self, expr: Any, msg: Any=None) -> None:
    """
    Check that the expression is true.
    """
    ...

  def assertFalse(self, expr: Any, msg: Any=None) -> None:
    """
    Check that the expression is false.
    """
    ...

  def assertIs(self, expr1: object, expr2: object, msg: Any=None) -> None:
    """
    Just like self.assertTrue(a is b), but with a nicer default message.
    """
    ...

  def assertIsNot(self, expr1: object, expr2: object, msg: Any=None) -> None:
    """
    Just like self.assertTrue(a is not b), but with a nicer default message.
    """
    ...

  def assertIsNone(self, obj: object, msg: Any=None) -> None:
    """
    Same as self.assertTrue(obj is None), with a nicer default message.
    """
    ...

  def assertIsNotNone(self, obj: object, msg: Any=None) -> None:
    """
    Included for symmetry with assertIsNone.
    """
    ...

  def assertIn(self, member: Any, container: Iterable[Any] | Container[Any], msg: Any=None) -> None:
    """
    Just like self.assertTrue(a in b), but with a nicer default message.
    """
    ...

  def assertNotIn(self, member: Any, container: Iterable[Any] | Container[Any], msg: Any=None) -> None:
    """
    Just like self.assertTrue(a not in b), but with a nicer default message.
    """
    ...

  def assertIsInstance(self, obj: object, cls: _ClassInfo, msg: Any=None) -> None:
    """
    Same as self.assertTrue(isinstance(obj, cls)), with a nicer default message.
    """
    ...

  def assertNotIsInstance(self, obj: object, cls: _ClassInfo, msg: Any=None) -> None:
    """
    Included for symmetry with assertIsInstance.
    """
    ...

  def assertGreater(self, a: SupportsDunderGT[_T], b: _T, msg: Any=None) -> None:
    """
    Just like self.assertTrue(a > b), but with a nicer default message.
    """
    ...

  def assertGreater(self, a: _T, b: SupportsDunderLT[_T], msg: Any=None) -> None:
    """
    Just like self.assertTrue(a > b), but with a nicer default message.
    """
    ...

  def assertGreaterEqual(self, a: SupportsDunderGE[_T], b: _T, msg: Any=None) -> None:
    """
    Just like self.assertTrue(a >= b), but with a nicer default message.
    """
    ...

  def assertGreaterEqual(self, a: _T, b: SupportsDunderLE[_T], msg: Any=None) -> None:
    """
    Just like self.assertTrue(a >= b), but with a nicer default message.
    """
    ...

  def assertLess(self, a: SupportsDunderLT[_T], b: _T, msg: Any=None) -> None:
    """
    Just like self.assertTrue(a < b), but with a nicer default message.
    """
    ...

  def assertLess(self, a: _T, b: SupportsDunderGT[_T], msg: Any=None) -> None:
    """
    Just like self.assertTrue(a < b), but with a nicer default message.
    """
    ...

  def assertLessEqual(self, a: SupportsDunderLE[_T], b: _T, msg: Any=None) -> None:
    """
    Just like self.assertTrue(a <= b), but with a nicer default message.
    """
    ...

  def assertLessEqual(self, a: _T, b: SupportsDunderGE[_T], msg: Any=None) -> None:
    """
    Just like self.assertTrue(a <= b), but with a nicer default message.
    """
    ...

  def assertRaises(self, expected_exception: type[BaseException] | tuple[type[BaseException], ...], callable: Callable[..., object], *args: Any, **kwargs: Any) -> None:
    """
    Fail unless an exception of class expected_exception is raised by the callable when invoked with specified positional and keyword arguments. If a different type of exception is raised, it will not be caught, and the test case will be deemed to have suffered an error, exactly as for an unexpected exception.
    """
    ...

  def assertRaises(self, expected_exception: type[_E] | tuple[type[_E], ...], *, msg: Any=...) -> _AssertRaisesContext[_E]:
    """
    Fail unless an exception of class expected_exception is raised by the callable when invoked with specified positional and keyword arguments. If a different type of exception is raised, it will not be caught, and the test case will be deemed to have suffered an error, exactly as for an unexpected exception.
    """
    ...

  def assertRaisesRegex(self, expected_exception: type[BaseException] | tuple[type[BaseException], ...], expected_regex: str | Pattern[str], callable: Callable[..., object], *args: Any, **kwargs: Any) -> None:
    """
    Asserts that the message in a raised exception matches a regex.
    """
    ...

  def assertRaisesRegex(self, expected_exception: type[_E] | tuple[type[_E], ...], expected_regex: str | Pattern[str], *, msg: Any=...) -> _AssertRaisesContext[_E]:
    """
    Asserts that the message in a raised exception matches a regex.
    """
    ...

  def assertWarns(self, expected_warning: type[Warning] | tuple[type[Warning], ...], callable: Callable[_P, object], *args: _P.args, **kwargs: _P.kwargs) -> None:
    """
    Fail unless a warning of class warnClass is triggered by the callable when invoked with specified positional and keyword arguments. If a different type of warning is triggered, it will not be handled: depending on the other warning filtering rules in effect, it might be silenced, printed out, or raised as an exception.
    """
    ...

  def assertWarns(self, expected_warning: type[Warning] | tuple[type[Warning], ...], *, msg: Any=...) -> _AssertWarnsContext:
    """
    Fail unless a warning of class warnClass is triggered by the callable when invoked with specified positional and keyword arguments. If a different type of warning is triggered, it will not be handled: depending on the other warning filtering rules in effect, it might be silenced, printed out, or raised as an exception.
    """
    ...

  def assertWarnsRegex(self, expected_warning: type[Warning] | tuple[type[Warning], ...], expected_regex: str | Pattern[str], callable: Callable[_P, object], *args: _P.args, **kwargs: _P.kwargs) -> None:
    """
    Asserts that the message in a triggered warning matches a regexp. Basic functioning is similar to assertWarns() with the addition that only warnings whose messages also match the regular expression are considered successful matches.
    """
    ...

  def assertWarnsRegex(self, expected_warning: type[Warning] | tuple[type[Warning], ...], expected_regex: str | Pattern[str], *, msg: Any=...) -> _AssertWarnsContext:
    """
    Asserts that the message in a triggered warning matches a regexp. Basic functioning is similar to assertWarns() with the addition that only warnings whose messages also match the regular expression are considered successful matches.
    """
    ...

  def assertLogs(self, logger: str | logging.Logger | None=None, level: int | str | None=None, formatter: logging.Formatter | None=None) -> _AssertLogsContext[_LoggingWatcher]:
    """
    Fail unless a log message of level *level* or higher is emitted on *logger_name* or its children. If omitted, *level* defaults to INFO and *logger* defaults to the root logger.
    """
    ...

  def assertLogs(self, logger: str | logging.Logger | None=None, level: int | str | None=None) -> _AssertLogsContext[_LoggingWatcher]:
    """
    Fail unless a log message of level *level* or higher is emitted on *logger_name* or its children. If omitted, *level* defaults to INFO and *logger* defaults to the root logger.
    """
    ...

  def assertNoLogs(self, logger: str | logging.Logger | None=None, level: int | str | None=None) -> _AssertLogsContext[None]:
    """
    Fail unless no log messages of level *level* or higher are emitted on *logger_name* or its children.
    """
    ...

  def assertAlmostEqual(self, first: _S, second: _S, places: None, msg: Any, delta: _SupportsAbsAndDunderGE) -> None:
    """
    Fail if the two objects are unequal as determined by their difference rounded to the given number of decimal places (default 7) and comparing to zero, or by comparing that the difference between the two objects is more than the given delta.
    """
    ...

  def assertAlmostEqual(self, first: _S, second: _S, places: None=None, msg: Any=None, *, delta: _SupportsAbsAndDunderGE) -> None:
    """
    Fail if the two objects are unequal as determined by their difference rounded to the given number of decimal places (default 7) and comparing to zero, or by comparing that the difference between the two objects is more than the given delta.
    """
    ...

  def assertAlmostEqual(self, first: SupportsSub[_T, SupportsAbs[SupportsRound[object]]], second: _T, places: int | None=None, msg: Any=None, delta: None=None) -> None:
    """
    Fail if the two objects are unequal as determined by their difference rounded to the given number of decimal places (default 7) and comparing to zero, or by comparing that the difference between the two objects is more than the given delta.
    """
    ...

  def assertAlmostEqual(self, first: _T, second: SupportsRSub[_T, SupportsAbs[SupportsRound[object]]], places: int | None=None, msg: Any=None, delta: None=None) -> None:
    """
    Fail if the two objects are unequal as determined by their difference rounded to the given number of decimal places (default 7) and comparing to zero, or by comparing that the difference between the two objects is more than the given delta.
    """
    ...

  def assertNotAlmostEqual(self, first: _S, second: _S, places: None, msg: Any, delta: _SupportsAbsAndDunderGE) -> None:
    """
    Fail if the two objects are equal as determined by their difference rounded to the given number of decimal places (default 7) and comparing to zero, or by comparing that the difference between the two objects is less than the given delta.
    """
    ...

  def assertNotAlmostEqual(self, first: _S, second: _S, places: None=None, msg: Any=None, *, delta: _SupportsAbsAndDunderGE) -> None:
    """
    Fail if the two objects are equal as determined by their difference rounded to the given number of decimal places (default 7) and comparing to zero, or by comparing that the difference between the two objects is less than the given delta.
    """
    ...

  def assertNotAlmostEqual(self, first: SupportsSub[_T, SupportsAbs[SupportsRound[object]]], second: _T, places: int | None=None, msg: Any=None, delta: None=None) -> None:
    """
    Fail if the two objects are equal as determined by their difference rounded to the given number of decimal places (default 7) and comparing to zero, or by comparing that the difference between the two objects is less than the given delta.
    """
    ...

  def assertNotAlmostEqual(self, first: _T, second: SupportsRSub[_T, SupportsAbs[SupportsRound[object]]], places: int | None=None, msg: Any=None, delta: None=None) -> None:
    """
    Fail if the two objects are equal as determined by their difference rounded to the given number of decimal places (default 7) and comparing to zero, or by comparing that the difference between the two objects is less than the given delta.
    """
    ...

  def assertRegex(self, text: AnyStr, expected_regex: AnyStr | Pattern[AnyStr], msg: Any=None) -> None:
    """
    Fail the test unless the text matches the regular expression.
    """
    ...

  def assertNotRegex(self, text: AnyStr, unexpected_regex: AnyStr | Pattern[AnyStr], msg: Any=None) -> None:
    """
    Fail the test if the text matches the regular expression.
    """
    ...

  def assertCountEqual(self, first: Iterable[Any], second: Iterable[Any], msg: Any=None) -> None:
    """
    Asserts that two iterables have the same elements, the same number of times, without regard to order.
    """
    ...

  def addTypeEqualityFunc(self, typeobj: type[Any], function: Callable[..., None]) -> None:
    """
    Add a type specific assertEqual style function to compare a type.
    """
    ...

  def assertMultiLineEqual(self, first: str, second: str, msg: Any=None) -> None:
    """
    Assert that two multi-line strings are equal.
    """
    ...

  def assertSequenceEqual(self, seq1: Sequence[Any], seq2: Sequence[Any], msg: Any=None, seq_type: type[Sequence[Any]] | None=None) -> None:
    """
    An equality assertion for ordered sequences (like lists and tuples).
    """
    ...

  def assertListEqual(self, list1: list[Any], list2: list[Any], msg: Any=None) -> None:
    """
    A list-specific equality assertion.
    """
    ...

  def assertTupleEqual(self, tuple1: tuple[Any, ...], tuple2: tuple[Any, ...], msg: Any=None) -> None:
    """
    A tuple-specific equality assertion.
    """
    ...

  def assertSetEqual(self, set1: AbstractSet[object], set2: AbstractSet[object], msg: Any=None) -> None:
    """
    A set-specific equality assertion.
    """
    ...

  def assertDictEqual(self, d1: Mapping[Any, object], d2: Mapping[Any, object], msg: Any=None) -> None:
    """
    Compare dictionaries by key and value, reporting differing entries when the assertion fails.
    """
    ...

  def fail(self, msg: Any=None) -> NoReturn:
    """
    Fail immediately, with the given message.
    """
    ...

  def countTestCases(self) -> int:
    """
    Return the number of individual test cases represented by this object for progress reporting.
    """
    ...

  def defaultTestResult(self) -> unittest.result.TestResult:
    """
    Returns `result.TestResult()`.
    """
    ...

  def id(self) -> str:
    """
    Returns `'%s.%s' % (strclass(self.__class__), self._testMethodName)`.
    """
    ...

  def shortDescription(self) -> str | None:
    """
    Returns a one-line description of the test, or None if no description has been provided.
    """
    ...

  def addCleanup(self, function: Callable[_P, object], /, *args: _P.args, **kwargs: _P.kwargs) -> None:
    """
    Add a function, with arguments, to be called when the test is completed. Functions added are called on a LIFO basis and are called after tearDown on test failure or success.
    """
    ...

  def enterContext(self, cm: AbstractContextManager[_T]) -> _T:
    """
    Enters the supplied context manager.
    """
    ...

  def doCleanups(self) -> None:
    """
    Execute all cleanup functions. Normally called for you after tearDown.
    """
    ...

  def addClassCleanup(self, function: Callable[_P, object], /, *args: _P.args, **kwargs: _P.kwargs) -> None:
    """
    Same as addCleanup, except the cleanup items are called even if setUpClass fails (unlike tearDownClass).
    """
    ...

  def doClassCleanups(self) -> None:
    """
    Execute all class cleanup functions. Normally called for you after tearDownClass.
    """
    ...

  def enterClassContext(self, cm: AbstractContextManager[_T]) -> _T:
    """
    Same as enterContext, but class-wide.
    """
    ...

  failUnlessEqual: assertEqual
  """
  Declared as `failUnlessEqual = assertEqual`.
  """

  assertEquals: assertEqual
  """
  Declared as `assertEquals = assertEqual`.
  """

  failIfEqual: assertNotEqual
  """
  Declared as `failIfEqual = assertNotEqual`.
  """

  assertNotEquals: assertNotEqual
  """
  Declared as `assertNotEquals = assertNotEqual`.
  """

  failUnless: assertTrue
  """
  Declared as `failUnless = assertTrue`.
  """

  assert_: assertTrue
  """
  Declared as `assert_ = assertTrue`.
  """

  failIf: assertFalse
  """
  Declared as `failIf = assertFalse`.
  """

  failUnlessRaises: assertRaises
  """
  Declared as `failUnlessRaises = assertRaises`.
  """

  failUnlessAlmostEqual: assertAlmostEqual
  """
  Declared as `failUnlessAlmostEqual = assertAlmostEqual`.
  """

  assertAlmostEquals: assertAlmostEqual
  """
  Declared as `assertAlmostEquals = assertAlmostEqual`.
  """

  failIfAlmostEqual: assertNotAlmostEqual
  """
  Declared as `failIfAlmostEqual = assertNotAlmostEqual`.
  """

  assertNotAlmostEquals: assertNotAlmostEqual
  """
  Declared as `assertNotAlmostEquals = assertNotAlmostEqual`.
  """

  assertRegexpMatches: assertRegex
  """
  Declared as `assertRegexpMatches = assertRegex`.
  """

  assertNotRegexpMatches: assertNotRegex
  """
  Declared as `assertNotRegexpMatches = assertNotRegex`.
  """

  assertRaisesRegexp: assertRaisesRegex
  """
  Declared as `assertRaisesRegexp = assertRaisesRegex`.
  """

  def assertDictContainsSubset(self, subset: Mapping[Any, Any], dictionary: Mapping[Any, Any], msg: object=None) -> None:
    """
    Checks whether dictionary is a superset of subset.
    """
    ...

  def assertIsSubclass(self, cls: type, superclass: type | tuple[type, ...], msg: Any=None) -> None:
    """
    Check the inheritance relationship using `issubclass`. The negative form fails when the class is a subclass.
    """
    ...

  def assertNotIsSubclass(self, cls: type, superclass: type | tuple[type, ...], msg: Any=None) -> None:
    """
    Check the inheritance relationship using `issubclass`. The negative form fails when the class is a subclass.
    """
    ...

  def assertHasAttr(self, obj: object, name: str, msg: Any=None) -> None:
    """
    Check whether the object exposes the named attribute. The negative form expects an absent attribute.
    """
    ...

  def assertNotHasAttr(self, obj: object, name: str, msg: Any=None) -> None:
    """
    Check whether the object exposes the named attribute. The negative form expects an absent attribute.
    """
    ...

  def assertStartsWith(self, s: _SB, prefix: _SB | tuple[_SB, ...], msg: Any=None) -> None:
    """
    Check the beginning of the string against the specified prefix. The negative form rejects a match.
    """
    ...

  def assertNotStartsWith(self, s: _SB, prefix: _SB | tuple[_SB, ...], msg: Any=None) -> None:
    """
    Check the beginning of the string against the specified prefix. The negative form rejects a match.
    """
    ...

  def assertEndsWith(self, s: _SB, suffix: _SB | tuple[_SB, ...], msg: Any=None) -> None:
    """
    Check the end of the string against the specified suffix. The negative form rejects a match.
    """
    ...

  def assertNotEndsWith(self, s: _SB, suffix: _SB | tuple[_SB, ...], msg: Any=None) -> None:
    """
    Check the end of the string against the specified suffix. The negative form rejects a match.
    """
    ...

class FunctionTestCase(TestCase):
  """
  A test case that wraps a test function.
  """

  def runTest(self) -> None:
    """
    Delegates to `self._testFunc()`.
    """
    ...
