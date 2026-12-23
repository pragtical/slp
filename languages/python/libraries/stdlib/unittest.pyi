"""
Python unit testing framework, based on Erich Gamma's JUnit and Kent Beck's Smalltalk testing framework (used with permission).
"""

def load_tests(loader: TestLoader, tests: TestSuite, pattern: str | None) -> TestSuite:
  """
  Hook called by test discovery to customize the test suite for this module.
  """
  ...

class IsolatedAsyncioTestCase(TestCase):
  """
  This class provides an API similar to `TestCase` and also accepts coroutines as test functions.
  """

  loop_factory: Callable[[], AbstractEventLoop] | None
  """
  Declared as `loop_factory = None`.
  """

  async def asyncSetUp(self) -> None:
    """Method called to prepare the test fixture. This is called after `TestCase.setUp`. This is called immediately before calling the test method; other than"""
    ...

  async def asyncTearDown(self) -> None:
    """Method called immediately after the test method has been called and the result recorded.  This is called before `TestCase.tearDown`. This is called even if the test method raised an exception, so the implementation in subclasses may need to be particularly careful about checking internal state.  Any exception, other than"""
    ...

  def addAsyncCleanup(self, func: Callable[_P, Awaitable[object]], /, *args: _P.args, **kwargs: _P.kwargs) -> None:
    """
    This method accepts a coroutine that can be used as a cleanup function.
    """
    ...

  async def enterAsyncContext(self, cm: AbstractAsyncContextManager[_T]) -> _T:
    """Enter the supplied `asynchronous context manager`.  If successful, also add its `object.__aexit__` method as a cleanup function by"""
    ...

class FunctionTestCase(TestCase):
  """
  This class implements the portion of the `TestCase` interface which allows the test runner to drive the test, but does not provide the methods which test code can use to check and report errors.  This is used to create test cases using legacy test code, allowing it to be integrated into a
  """

  def runTest(self) -> None:
    """
    Call `obj.runTest()` on a `FunctionTestCase` instance. The operation returns no value.
    """
    ...

class SkipTest(Exception):
  """
  This exception is raised to skip a test.
  """

class TestCase:
  """
  Instances of the `TestCase` class represent the logical test units in the `!unittest` universe.  This class is intended to be used as a base class, with specific tests being implemented by concrete subclasses.  This class implements the interface needed by the test runner to allow it to drive the tests, and methods that the test code can use to check for and report various kinds of failure.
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
    Method called to prepare the test fixture.  This is called immediately before calling the test method; other than `AssertionError` or `SkipTest`, any exception raised by this method will be considered an error rather than a test failure. The default implementation does nothing.
    """
    ...

  def tearDown(self) -> None:
    """
    Method called immediately after the test method has been called and the result recorded.  This is called even if the test method raised an exception, so the implementation in subclasses may need to be particularly careful about checking internal state.  Any exception, other than
    """
    ...

  def setUpClass(self) -> None:
    """
    Call `obj.setUpClass()` on a `TestCase` instance. The operation returns no value.
    """
    ...

  def tearDownClass(self) -> None:
    """
    Call `obj.tearDownClass()` on a `TestCase` instance. The operation returns no value.
    """
    ...

  def run(self, result: unittest.result.TestResult | None=None) -> unittest.result.TestResult | None:
    """
    Run the test, collecting the result into the `TestResult` object passed as *result*.  If *result* is omitted or `None`, a temporary result object is created (by calling the `defaultTestResult` method) and used. The result object is returned to `run`'s caller.
    """
    ...

  def skipTest(self, reason: Any) -> NoReturn:
    """
    Calling this during a test method or `setUp` skips the current test.  See `unittest-skipping` for more information.
    """
    ...

  def subTest(self, msg: Any=..., **params: Any) -> AbstractContextManager[None]:
    """
    Return a context manager which executes the enclosed code block as a subtest.  *msg* and *params* are optional, arbitrary values which are displayed whenever a subtest fails, allowing you to identify them clearly.
    """
    ...

  def debug(self) -> None:
    """
    Run the test without collecting the result.  This allows exceptions raised by the test to be propagated to the caller, and can be used to support running tests under a debugger.
    """
    ...

  def assertEqual(self, first: Any, second: Any, msg: Any=None) -> None:
    """
    Test that *first* and *second* are equal.  If the values do not compare equal, the test will fail.
    """
    ...

  def assertNotEqual(self, first: Any, second: Any, msg: Any=None) -> None:
    """
    Test that *first* and *second* are not equal.  If the values do compare equal, the test will fail.
    """
    ...

  def assertTrue(self, expr: Any, msg: Any=None) -> None:
    """
    Test that *expr* is true (or false).
    """
    ...

  def assertFalse(self, expr: Any, msg: Any=None) -> None:
    """
    Call `obj.assertFalse(expr, msg)` on a `TestCase` instance. The operation returns no value.
    """
    ...

  def assertIs(self, expr1: object, expr2: object, msg: Any=None) -> None:
    """
    Test that *first* and *second* are (or are not) the same object.
    """
    ...

  def assertIsNot(self, expr1: object, expr2: object, msg: Any=None) -> None:
    """
    Call `obj.assertIsNot(expr1, expr2, msg)` on a `TestCase` instance. The operation returns no value.
    """
    ...

  def assertIsNone(self, obj: object, msg: Any=None) -> None:
    """
    Test that *expr* is (or is not) `None`.
    """
    ...

  def assertIsNotNone(self, obj: object, msg: Any=None) -> None:
    """
    Call `obj.assertIsNotNone(obj, msg)` on a `TestCase` instance. The operation returns no value.
    """
    ...

  def assertIn(self, member: Any, container: Iterable[Any] | Container[Any], msg: Any=None) -> None:
    """
    Test that *member* is (or is not) in *container*.
    """
    ...

  def assertNotIn(self, member: Any, container: Iterable[Any] | Container[Any], msg: Any=None) -> None:
    """
    Call `obj.assertNotIn(member, container, msg)` on a `TestCase` instance. The operation returns no value.
    """
    ...

  def assertIsInstance(self, obj: object, cls: _ClassInfo, msg: Any=None) -> None:
    """
    Test that *obj* is (or is not) an instance of *cls* (which can be a class or a tuple of classes, as supported by isinstance`). To check for the exact type, use :func:`assertIs(type(obj), cls).
    """
    ...

  def assertNotIsInstance(self, obj: object, cls: _ClassInfo, msg: Any=None) -> None:
    """
    Call `obj.assertNotIsInstance(obj, cls, msg)` on a `TestCase` instance. The operation returns no value.
    """
    ...

  def assertGreater(self, a: SupportsDunderGT[_T], b: _T, msg: Any=None) -> None:
    """
    Call `obj.assertGreater(a, b, msg)` on a `TestCase` instance. The operation returns no value.
    """
    ...

  def assertGreater(self, a: _T, b: SupportsDunderLT[_T], msg: Any=None) -> None:
    """
    Call `obj.assertGreater(a, b, msg)` on a `TestCase` instance. The operation returns no value.
    """
    ...

  def assertGreaterEqual(self, a: SupportsDunderGE[_T], b: _T, msg: Any=None) -> None:
    """
    Call `obj.assertGreaterEqual(a, b, msg)` on a `TestCase` instance. The operation returns no value.
    """
    ...

  def assertGreaterEqual(self, a: _T, b: SupportsDunderLE[_T], msg: Any=None) -> None:
    """
    Call `obj.assertGreaterEqual(a, b, msg)` on a `TestCase` instance. The operation returns no value.
    """
    ...

  def assertLess(self, a: SupportsDunderLT[_T], b: _T, msg: Any=None) -> None:
    """
    Call `obj.assertLess(a, b, msg)` on a `TestCase` instance. The operation returns no value.
    """
    ...

  def assertLess(self, a: _T, b: SupportsDunderGT[_T], msg: Any=None) -> None:
    """
    Call `obj.assertLess(a, b, msg)` on a `TestCase` instance. The operation returns no value.
    """
    ...

  def assertLessEqual(self, a: SupportsDunderLE[_T], b: _T, msg: Any=None) -> None:
    """
    Call `obj.assertLessEqual(a, b, msg)` on a `TestCase` instance. The operation returns no value.
    """
    ...

  def assertLessEqual(self, a: _T, b: SupportsDunderGE[_T], msg: Any=None) -> None:
    """
    Call `obj.assertLessEqual(a, b, msg)` on a `TestCase` instance. The operation returns no value.
    """
    ...

  def assertRaises(self, expected_exception: type[BaseException] | tuple[type[BaseException], ...], callable: Callable[..., object], *args: Any, **kwargs: Any) -> None:
    """
    Test that an exception is raised when *callable* is called with any positional or keyword arguments that are also passed to
    """
    ...

  def assertRaises(self, expected_exception: type[_E] | tuple[type[_E], ...], *, msg: Any=...) -> _AssertRaisesContext[_E]:
    """
    Test that an exception is raised when *callable* is called with any positional or keyword arguments that are also passed to
    """
    ...

  def assertRaisesRegex(self, expected_exception: type[BaseException] | tuple[type[BaseException], ...], expected_regex: str | Pattern[str], callable: Callable[..., object], *args: Any, **kwargs: Any) -> None:
    """
    Call `obj.assertRaisesRegex(expected_exception, expected_regex, callable)` on a `TestCase` instance. The operation returns no value.
    """
    ...

  def assertRaisesRegex(self, expected_exception: type[_E] | tuple[type[_E], ...], expected_regex: str | Pattern[str], *, msg: Any=...) -> _AssertRaisesContext[_E]:
    """
    Call `obj.assertRaisesRegex(expected_exception, expected_regex, msg)` on a `TestCase` instance. The annotated result is `_AssertRaisesContext[_E]`.
    """
    ...

  def assertWarns(self, expected_warning: type[Warning] | tuple[type[Warning], ...], callable: Callable[_P, object], *args: _P.args, **kwargs: _P.kwargs) -> None:
    """
    Test that a warning is triggered when *callable* is called with any positional or keyword arguments that are also passed to
    """
    ...

  def assertWarns(self, expected_warning: type[Warning] | tuple[type[Warning], ...], *, msg: Any=...) -> _AssertWarnsContext:
    """
    Test that a warning is triggered when *callable* is called with any positional or keyword arguments that are also passed to
    """
    ...

  def assertWarnsRegex(self, expected_warning: type[Warning] | tuple[type[Warning], ...], expected_regex: str | Pattern[str], callable: Callable[_P, object], *args: _P.args, **kwargs: _P.kwargs) -> None:
    """
    Call `obj.assertWarnsRegex(expected_warning, expected_regex, callable)` on a `TestCase` instance. The operation returns no value.
    """
    ...

  def assertWarnsRegex(self, expected_warning: type[Warning] | tuple[type[Warning], ...], expected_regex: str | Pattern[str], *, msg: Any=...) -> _AssertWarnsContext:
    """
    Call `obj.assertWarnsRegex(expected_warning, expected_regex, msg)` on a `TestCase` instance. The annotated result is `_AssertWarnsContext`.
    """
    ...

  def assertLogs(self, logger: str | logging.Logger | None=None, level: int | str | None=None, formatter: logging.Formatter | None=None) -> _AssertLogsContext[_LoggingWatcher]:
    """
    A context manager to test that at least one message is logged on the *logger* or one of its children, with at least the given *level*.
    """
    ...

  def assertLogs(self, logger: str | logging.Logger | None=None, level: int | str | None=None) -> _AssertLogsContext[_LoggingWatcher]:
    """
    A context manager to test that at least one message is logged on the *logger* or one of its children, with at least the given *level*.
    """
    ...

  def assertNoLogs(self, logger: str | logging.Logger | None=None, level: int | str | None=None) -> _AssertLogsContext[None]:
    """
    A context manager to test that no messages are logged on the *logger* or one of its children, with at least the given *level*.
    """
    ...

  def assertAlmostEqual(self, first: _S, second: _S, places: None, msg: Any, delta: _SupportsAbsAndDunderGE) -> None:
    """
    Test that *first* and *second* are approximately (or not approximately) equal by computing the difference, rounding to the given number of decimal *places* (default 7), and comparing to zero.  Note that these methods round the values to the given number of *decimal places* (i.e. like the `round` function) and not *significant digits*.
    """
    ...

  def assertAlmostEqual(self, first: _S, second: _S, places: None=None, msg: Any=None, *, delta: _SupportsAbsAndDunderGE) -> None:
    """
    Test that *first* and *second* are approximately (or not approximately) equal by computing the difference, rounding to the given number of decimal *places* (default 7), and comparing to zero.  Note that these methods round the values to the given number of *decimal places* (i.e. like the `round` function) and not *significant digits*.
    """
    ...

  def assertAlmostEqual(self, first: SupportsSub[_T, SupportsAbs[SupportsRound[object]]], second: _T, places: int | None=None, msg: Any=None, delta: None=None) -> None:
    """
    Test that *first* and *second* are approximately (or not approximately) equal by computing the difference, rounding to the given number of decimal *places* (default 7), and comparing to zero.  Note that these methods round the values to the given number of *decimal places* (i.e. like the `round` function) and not *significant digits*.
    """
    ...

  def assertAlmostEqual(self, first: _T, second: SupportsRSub[_T, SupportsAbs[SupportsRound[object]]], places: int | None=None, msg: Any=None, delta: None=None) -> None:
    """
    Test that *first* and *second* are approximately (or not approximately) equal by computing the difference, rounding to the given number of decimal *places* (default 7), and comparing to zero.  Note that these methods round the values to the given number of *decimal places* (i.e. like the `round` function) and not *significant digits*.
    """
    ...

  def assertNotAlmostEqual(self, first: _S, second: _S, places: None, msg: Any, delta: _SupportsAbsAndDunderGE) -> None:
    """
    Call `obj.assertNotAlmostEqual(first, second, places, msg, delta)` on a `TestCase` instance. The operation returns no value.
    """
    ...

  def assertNotAlmostEqual(self, first: _S, second: _S, places: None=None, msg: Any=None, *, delta: _SupportsAbsAndDunderGE) -> None:
    """
    Call `obj.assertNotAlmostEqual(first, second, places, msg, delta)` on a `TestCase` instance. The operation returns no value.
    """
    ...

  def assertNotAlmostEqual(self, first: SupportsSub[_T, SupportsAbs[SupportsRound[object]]], second: _T, places: int | None=None, msg: Any=None, delta: None=None) -> None:
    """
    Call `obj.assertNotAlmostEqual(first, second, places, msg, delta)` on a `TestCase` instance. The operation returns no value.
    """
    ...

  def assertNotAlmostEqual(self, first: _T, second: SupportsRSub[_T, SupportsAbs[SupportsRound[object]]], places: int | None=None, msg: Any=None, delta: None=None) -> None:
    """
    Call `obj.assertNotAlmostEqual(first, second, places, msg, delta)` on a `TestCase` instance. The operation returns no value.
    """
    ...

  def assertRegex(self, text: AnyStr, expected_regex: AnyStr | Pattern[AnyStr], msg: Any=None) -> None:
    """
    Test that a *regex* search matches (or does not match) *text*.  In case of failure, the error message will include the pattern and the *text* (or the pattern and the part of *text* that unexpectedly matched).  *regex* may be a regular expression object or a string containing a regular expression suitable for use by `re.search`.
    """
    ...

  def assertNotRegex(self, text: AnyStr, unexpected_regex: AnyStr | Pattern[AnyStr], msg: Any=None) -> None:
    """
    Call `obj.assertNotRegex(text, unexpected_regex, msg)` on a `TestCase` instance. The operation returns no value.
    """
    ...

  def assertCountEqual(self, first: Iterable[Any], second: Iterable[Any], msg: Any=None) -> None:
    """
    Test that sequence *first* contains the same elements as *second*, regardless of their order. When they don't, an error message listing the differences between the sequences will be generated.
    """
    ...

  def addTypeEqualityFunc(self, typeobj: type[Any], function: Callable[..., None]) -> None:
    """
    Registers a type-specific method called by `assertEqual` to check if two objects of exactly the same *typeobj* (not subclasses) compare equal.  *function* must take two positional arguments and a third msg=None keyword argument just as `assertEqual` does.  It must raise
    """
    ...

  def assertMultiLineEqual(self, first: str, second: str, msg: Any=None) -> None:
    """
    Test that the multiline string *first* is equal to the string *second*. When not equal a diff of the two strings highlighting the differences will be included in the error message. This method is used by default when comparing strings with `assertEqual`.
    """
    ...

  def assertSequenceEqual(self, seq1: Sequence[Any], seq2: Sequence[Any], msg: Any=None, seq_type: type[Sequence[Any]] | None=None) -> None:
    """
    Tests that two sequences are equal.  If a *seq_type* is supplied, both *first* and *second* must be instances of *seq_type* or a failure will be raised.  If the sequences are different an error message is constructed that shows the difference between the two.
    """
    ...

  def assertListEqual(self, list1: list[Any], list2: list[Any], msg: Any=None) -> None:
    """
    Tests that two lists or tuples are equal.  If not, an error message is constructed that shows only the differences between the two.  An error is also raised if either of the parameters are of the wrong type. These methods are used by default when comparing lists or tuples with
    """
    ...

  def assertTupleEqual(self, tuple1: tuple[Any, ...], tuple2: tuple[Any, ...], msg: Any=None) -> None:
    """
    Call `obj.assertTupleEqual(tuple1, tuple2, msg)` on a `TestCase` instance. The operation returns no value.
    """
    ...

  def assertSetEqual(self, set1: AbstractSet[object], set2: AbstractSet[object], msg: Any=None) -> None:
    """
    Tests that two sets are equal.  If not, an error message is constructed that lists the differences between the sets.  This method is used by default when comparing sets or frozensets with `assertEqual`.
    """
    ...

  def assertDictEqual(self, d1: Mapping[Any, object], d2: Mapping[Any, object], msg: Any=None) -> None:
    """
    Test that two dictionaries are equal.  If not, an error message is constructed that shows the differences in the dictionaries. This method will be used by default to compare dictionaries in calls to `assertEqual`.
    """
    ...

  def fail(self, msg: Any=None) -> NoReturn:
    """
    Signals a test failure unconditionally, with *msg* or `None` for the error message.
    """
    ...

  def countTestCases(self) -> int:
    """
    Return the number of tests represented by this test object.  For
    """
    ...

  def defaultTestResult(self) -> unittest.result.TestResult:
    """
    Return an instance of the test result class that should be used for this test case class (if no other result instance is provided to the
    """
    ...

  def id(self) -> str:
    """
    Return a string identifying the specific test case.  This is usually the full name of the test method, including the module and class name.
    """
    ...

  def shortDescription(self) -> str | None:
    """
    Returns a description of the test, or `None` if no description has been provided.  The default implementation of this method returns the first line of the test method's docstring, if available, or `None`.
    """
    ...

  def addCleanup(self, function: Callable[_P, object], /, *args: _P.args, **kwargs: _P.kwargs) -> None:
    """
    Add a function to be called after `tearDown` to cleanup resources used during the test. Functions will be called in reverse order to the order they are added (`LIFO (last-in, first-out)`).  They are called with any arguments and keyword arguments passed into
    """
    ...

  def enterContext(self, cm: AbstractContextManager[_T]) -> _T:
    """
    Enter the supplied `context manager`.  If successful, also add its `object.__exit__` method as a cleanup function by
    """
    ...

  def doCleanups(self) -> None:
    """
    This method is called unconditionally after `tearDown`, or after `setUp` if `setUp` raises an exception.
    """
    ...

  def addClassCleanup(self, function: Callable[_P, object], /, *args: _P.args, **kwargs: _P.kwargs) -> None:
    """
    Add a function to be called after `tearDownClass` to cleanup resources used during the test class. Functions will be called in reverse order to the order they are added (`LIFO (last-in, first-out)`). They are called with any arguments and keyword arguments passed into
    """
    ...

  def doClassCleanups(self) -> None:
    """
    This method is called unconditionally after `tearDownClass`, or after `setUpClass` if `setUpClass` raises an exception.
    """
    ...

  def enterClassContext(self, cm: AbstractContextManager[_T]) -> _T:
    """
    Enter the supplied `context manager`.  If successful, also add its `object.__exit__` method as a cleanup function by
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
    Call `obj.assertDictContainsSubset(subset, dictionary, msg)` on a `TestCase` instance. The operation returns no value.
    """
    ...

  def assertIsSubclass(self, cls: type, superclass: type | tuple[type, ...], msg: Any=None) -> None:
    """
    Test that *cls* is (or is not) a subclass of *superclass* (which can be a class or a tuple of classes, as supported by issubclass`). To check for the exact type, use :func:`assertIs(cls, superclass).
    """
    ...

  def assertNotIsSubclass(self, cls: type, superclass: type | tuple[type, ...], msg: Any=None) -> None:
    """
    Call `obj.assertNotIsSubclass(cls, superclass, msg)` on a `TestCase` instance. The operation returns no value.
    """
    ...

  def assertHasAttr(self, obj: object, name: str, msg: Any=None) -> None:
    """
    Call `obj.assertHasAttr(obj, name, msg)` on a `TestCase` instance. The operation returns no value.
    """
    ...

  def assertNotHasAttr(self, obj: object, name: str, msg: Any=None) -> None:
    """
    Test that the object *obj* has (or has not) an attribute *name*.
    """
    ...

  def assertStartsWith(self, s: _SB, prefix: _SB | tuple[_SB, ...], msg: Any=None) -> None:
    """
    Call `obj.assertStartsWith(s, prefix, msg)` on a `TestCase` instance. The operation returns no value.
    """
    ...

  def assertNotStartsWith(self, s: _SB, prefix: _SB | tuple[_SB, ...], msg: Any=None) -> None:
    """
    Test that the Unicode or byte string *s* starts (or does not start) with a *prefix*. *prefix* can also be a tuple of strings to try.
    """
    ...

  def assertEndsWith(self, s: _SB, suffix: _SB | tuple[_SB, ...], msg: Any=None) -> None:
    """
    Call `obj.assertEndsWith(s, suffix, msg)` on a `TestCase` instance. The operation returns no value.
    """
    ...

  def assertNotEndsWith(self, s: _SB, suffix: _SB | tuple[_SB, ...], msg: Any=None) -> None:
    """
    Test that the Unicode or byte string *s* ends (or does not end) with a *suffix*. *suffix* can also be a tuple of strings to try.
    """
    ...

def addModuleCleanup(function: Callable[_P, object], /, *args: _P.args, **kwargs: _P.kwargs) -> None:
  """
  Add a function to be called after `tearDownModule` to cleanup resources used during the test class. Functions will be called in reverse order to the order they are added (`LIFO (last-in, first-out)`). They are called with any arguments and keyword arguments passed into
  """
  ...

def expectedFailure(test_item: _FT) -> _FT:
  """
  Call `unittest.expectedFailure(test_item)`. The annotated result is `_FT`.
  """
  ...

def skip(reason: str) -> Callable[[_FT], _FT]:
  """
  Call `unittest.skip(reason)`. The annotated result is `Callable[[_FT], _FT]`.
  """
  ...

def skipIf(condition: object, reason: str) -> Callable[[_FT], _FT]:
  """
  Call `unittest.skipIf(condition, reason)`. The annotated result is `Callable[[_FT], _FT]`.
  """
  ...

def skipUnless(condition: object, reason: str) -> Callable[[_FT], _FT]:
  """
  Call `unittest.skipUnless(condition, reason)`. The annotated result is `Callable[[_FT], _FT]`.
  """
  ...

class TestLoader:
  """
  The `TestLoader` class is used to create test suites from classes and modules.  Normally, there is no need to create an instance of this class; the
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
    Call `obj.loadTestsFromTestCase(testCaseClass)` on a `TestLoader` instance. The annotated result is `unittest.suite.TestSuite`.
    """
    ...

  def loadTestsFromModule(self, module: ModuleType, *, pattern: str | None=None) -> unittest.suite.TestSuite:
    """
    Return a suite of all test cases contained in the given module. This method searches *module* for classes derived from `TestCase` and creates an instance of the class for each test method defined for the class.
    """
    ...

  def loadTestsFromModule(self, module: ModuleType, *args: Any, pattern: str | None=None) -> unittest.suite.TestSuite:
    """
    Return a suite of all test cases contained in the given module. This method searches *module* for classes derived from `TestCase` and creates an instance of the class for each test method defined for the class.
    """
    ...

  def loadTestsFromName(self, name: str, module: ModuleType | None=None) -> unittest.suite.TestSuite:
    """
    Return a suite of all test cases given a string specifier.
    """
    ...

  def loadTestsFromNames(self, names: Sequence[str], module: ModuleType | None=None) -> unittest.suite.TestSuite:
    """
    Similar to `loadTestsFromName`, but takes a sequence of names rather than a single name.  The return value is a test suite which supports all the tests defined for each name.
    """
    ...

  def getTestCaseNames(self, testCaseClass: type[unittest.case.TestCase]) -> Sequence[str]:
    """
    Return a sorted sequence of method names found within *testCaseClass*; this should be a subclass of `TestCase`.
    """
    ...

  def discover(self, start_dir: str, pattern: str='test*.py', top_level_dir: str | None=None) -> unittest.suite.TestSuite:
    """
    Find all the test modules by recursing into subdirectories from the specified start directory, and return a TestSuite object containing them. Only test files that match *pattern* will be loaded. (Using shell style pattern matching.) Only module names that are importable (i.e. are valid Python identifiers) will be loaded.
    """
    ...

defaultTestLoader: TestLoader
"""
Instance of the `TestLoader` class intended to be shared.  If no customization of the `TestLoader` is needed, this instance can be used instead of repeatedly creating new instances.
"""

class TestProgram:
  """
  Use `unittest.TestProgram` in annotations or in `isinstance(value, unittest.TestProgram)` for runtime classes.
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
    Call `obj.usageExit(msg)` on a `TestProgram` instance. The operation returns no value.
    """
    ...

  def parseArgs(self, argv: list[str]) -> None:
    """
    Call `obj.parseArgs(argv)` on a `TestProgram` instance. The operation returns no value.
    """
    ...

  def createTests(self, from_discovery: bool=False, Loader: unittest.loader.TestLoader | None=None) -> None:
    """
    Call `obj.createTests(from_discovery, Loader)` on a `TestProgram` instance. The operation returns no value.
    """
    ...

  def runTests(self) -> None:
    """
    Call `obj.runTests()` on a `TestProgram` instance. The operation returns no value.
    """
    ...

main: TestProgram
"""
Declared as `main = TestProgram`.
"""

class TestResult:
  """
  This class is used to compile information about which tests have succeeded and which have failed.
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
    Call `obj.printErrors()` on a `TestResult` instance. The operation returns no value.
    """
    ...

  def wasSuccessful(self) -> bool:
    """
    Return `True` if all tests run so far have passed, otherwise returns `False`.
    """
    ...

  def stop(self) -> None:
    """
    This method can be called to signal that the set of tests being run should be aborted by setting the `shouldStop` attribute to `True`.
    """
    ...

  def startTest(self, test: unittest.case.TestCase) -> None:
    """
    Called when the test case *test* is about to be run.
    """
    ...

  def stopTest(self, test: unittest.case.TestCase) -> None:
    """
    Called after the test case *test* has been executed, regardless of the outcome.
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
    Called when the test case *test* raises an unexpected exception. *err* is a tuple of the form returned by `sys.exc_info`: `(type, value, traceback)`.
    """
    ...

  def addFailure(self, test: unittest.case.TestCase, err: OptExcInfo) -> None:
    """
    Called when the test case *test* signals a failure. *err* is a tuple of the form returned by `sys.exc_info`: `(type, value, traceback)`.
    """
    ...

  def addSuccess(self, test: unittest.case.TestCase) -> None:
    """
    Called when the test case *test* succeeds.
    """
    ...

  def addSkip(self, test: unittest.case.TestCase, reason: str) -> None:
    """
    Called when the test case *test* is skipped.  *reason* is the reason the test gave for skipping.
    """
    ...

  def addExpectedFailure(self, test: unittest.case.TestCase, err: OptExcInfo) -> None:
    """
    Called when the test case *test* fails or errors, but was marked with the `expectedFailure` decorator.
    """
    ...

  def addUnexpectedSuccess(self, test: unittest.case.TestCase) -> None:
    """
    Called when the test case *test* was marked with the
    """
    ...

  def addSubTest(self, test: unittest.case.TestCase, subtest: unittest.case.TestCase, err: OptExcInfo | None) -> None:
    """
    Called when a subtest finishes.  *test* is the test case corresponding to the test method.  *subtest* is a custom
    """
    ...

  def addDuration(self, test: unittest.case.TestCase, elapsed: float) -> None:
    """
    Called when the test case finishes.  *elapsed* is the time represented in seconds, and it includes the execution of cleanup functions.
    """
    ...

class TextTestResult:
  """
  A concrete implementation of `TestResult` used by the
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
    Call `obj.getDescription(test)` on a `TextTestResult` instance. The annotated result is `str`.
    """
    ...

  def printErrorList(self, flavour: str, errors: Iterable[tuple[unittest.case.TestCase, str]]) -> None:
    """
    Call `obj.printErrorList(flavour, errors)` on a `TextTestResult` instance. The operation returns no value.
    """
    ...

class TextTestRunner:
  """
  A basic test runner implementation that outputs results to a stream. If *stream* is `None`, the default, `sys.stderr` is used as the output stream. This class has a few configurable parameters, but is essentially very simple.  Graphical applications which run test suites should provide alternate implementations. Such implementations should accept `**kwargs` as the interface to construct runners changes when features are added to unittest.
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
    This method is the main public interface to the `TextTestRunner`. This method takes a `TestSuite` or `TestCase` instance. A
    """
    ...

def installHandler() -> None:
  """
  Install the control-c handler. When a `signal.SIGINT` is received (usually in response to the user pressing control-c) all registered results have `TestResult.stop` called.
  """
  ...

def registerResult(result: unittest.result.TestResult) -> None:
  """
  Register a `TestResult` object for control-c handling. Registering a result stores a weak reference to it, so it doesn't prevent the result from being garbage collected.
  """
  ...

def removeHandler(method: None=None) -> None:
  """
  Call `unittest.removeHandler(method)`. The operation returns no value.
  """
  ...

def removeHandler(method: Callable[_P, _T]) -> Callable[_P, _T]:
  """
  Call `unittest.removeHandler(method)`. The annotated result is `Callable[_P, _T]`.
  """
  ...

def removeResult(result: unittest.result.TestResult) -> bool:
  """
  Remove a registered result. Once a result has been removed then
  """
  ...

class BaseTestSuite:
  """
  Use `unittest.BaseTestSuite` in annotations or in `isinstance(value, unittest.BaseTestSuite)` for runtime classes.
  """

  def addTest(self, test: _TestType) -> None:
    """
    Call `obj.addTest(test)` on a `BaseTestSuite` instance. The operation returns no value.
    """
    ...

  def addTests(self, tests: Iterable[_TestType]) -> None:
    """
    Call `obj.addTests(tests)` on a `BaseTestSuite` instance. The operation returns no value.
    """
    ...

  def run(self, result: unittest.result.TestResult) -> unittest.result.TestResult:
    """
    Call `obj.run(result)` on a `BaseTestSuite` instance. The annotated result is `unittest.result.TestResult`.
    """
    ...

  def debug(self) -> None:
    """
    Call `obj.debug()` on a `BaseTestSuite` instance. The operation returns no value.
    """
    ...

  def countTestCases(self) -> int:
    """
    Call `obj.countTestCases()` on a `BaseTestSuite` instance. The annotated result is `int`.
    """
    ...

class TestSuite(BaseTestSuite):
  """
  This class represents an aggregation of individual test cases and test suites. The class presents the interface needed by the test runner to allow it to be run as any other test case.  Running a `TestSuite` instance is the same as iterating over the suite, running each test individually.
  """

  def run(self, result: unittest.result.TestResult, debug: bool=False) -> unittest.result.TestResult:
    """
    Run the tests associated with this suite, collecting the result into the test result object passed as *result*.  Note that unlike
    """
    ...

def doModuleCleanups() -> None:
  """
  This function is called unconditionally after `tearDownModule`, or after `setUpModule` if `setUpModule` raises an exception.
  """
  ...

def enterModuleContext(cm: AbstractContextManager[_T]) -> _T:
  """
  Enter the supplied `context manager`.  If successful, also add its `object.__exit__` method as a cleanup function by
  """
  ...

def findTestCases(module: ModuleType, prefix: str='test', sortUsing: _SortComparisonMethod=..., suiteClass: _SuiteClass=...) -> unittest.suite.TestSuite:
  """
  Call `unittest.findTestCases(module, prefix, sortUsing, suiteClass)`. The annotated result is `unittest.suite.TestSuite`.
  """
  ...

def getTestCaseNames(testCaseClass: type[unittest.case.TestCase], prefix: str, sortUsing: _SortComparisonMethod=..., testNamePatterns: list[str] | None=None) -> Sequence[str]:
  """
  Call `unittest.getTestCaseNames(testCaseClass, prefix, sortUsing, testNamePatterns)`. The annotated result is `Sequence[str]`.
  """
  ...

def makeSuite(testCaseClass: type[unittest.case.TestCase], prefix: str='test', sortUsing: _SortComparisonMethod=..., suiteClass: _SuiteClass=...) -> unittest.suite.TestSuite:
  """
  Call `unittest.makeSuite(testCaseClass, prefix, sortUsing, suiteClass)`. The annotated result is `unittest.suite.TestSuite`.
  """
  ...
