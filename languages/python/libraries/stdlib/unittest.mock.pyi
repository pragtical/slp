"""
mock object library.
"""

FILTER_DIR: bool
"""
Reference `unittest.mock.FILTER_DIR` by name instead of assuming a particular numeric value. Check availability with `hasattr(unittest.mock, 'FILTER_DIR')` on other platforms.
"""

sentinel: _Sentinel
"""
The `sentinel` object provides a convenient way of providing unique objects for your tests.
"""

DEFAULT: Any
"""
The `DEFAULT` object is a pre-created sentinel (actually `sentinel.DEFAULT`). It can be used by `Mock.side_effect` functions to indicate that the normal return value should be used.
"""

call: _Call
"""
Access `unittest.mock.call` as a `_Call` value after importing `unittest.mock`.
"""

class Base:
  """
  Represents base in `unittest.mock`. Refer to it as `unittest.mock.Base` in annotations and type checks.
  """

class NonCallableMock(Base, Any):
  """
  A non-callable version of `Mock`
  """

  def assert_called_with(self, *args: Any, **kwargs: Any) -> None:
    """
    assert that the last call was made with the specified arguments.
    """
    ...

  def assert_not_called(self) -> None:
    """
    assert that the mock was never called.
    """
    ...

  def assert_called_once_with(self, *args: Any, **kwargs: Any) -> None:
    """
    assert that the mock was called exactly once and that that call was with the specified arguments.
    """
    ...

  def assert_called(self) -> None:
    """
    assert that the mock was called at least once
    """
    ...

  def assert_called_once(self) -> None:
    """
    assert that the mock was called only once.
    """
    ...

  def reset_mock(self, visited: Any=None, *, return_value: bool=False, side_effect: bool=False) -> None:
    """
    Restore the mock object to its initial state.
    """
    ...

  def assert_any_call(self, *args: Any, **kwargs: Any) -> None:
    """
    assert the mock has been called with the specified arguments.
    """
    ...

  def assert_has_calls(self, calls: Sequence[_Call], any_order: bool=False) -> None:
    """
    assert the mock has been called with the specified calls. The `mock_calls` list is checked for the calls.
    """
    ...

  def mock_add_spec(self, spec: Any, spec_set: bool=False) -> None:
    """
    Add a spec to a mock. `spec` can either be an object or a list of strings. Only attributes on the `spec` can be fetched as attributes from the mock.
    """
    ...

  def attach_mock(self, mock: NonCallableMock, attribute: str) -> None:
    """
    Attach a mock as an attribute of this one, replacing its name and parent. Calls to the attached mock will be recorded in the `method_calls` and `mock_calls` attributes of this one.
    """
    ...

  def configure_mock(self, **kwargs: Any) -> None:
    """
    Set attributes on the mock through keyword arguments.
    """
    ...

  return_value: Any
  """
  Read `value.return_value` on a `NonCallableMock` instance. The annotated type is `Any`.
  """

  side_effect: Any
  """
  Read `value.side_effect` on a `NonCallableMock` instance. The annotated type is `Any`.
  """

  called: bool
  """
  Read `value.called` on a `NonCallableMock` instance. The annotated type is `bool`.
  """

  call_count: int
  """
  Read `value.call_count` on a `NonCallableMock` instance. The annotated type is `int`.
  """

  call_args: _Call | MaybeNone
  """
  Read `value.call_args` on a `NonCallableMock` instance. Handle `None` before using the value.
  """

  call_args_list: _CallList
  """
  Read `value.call_args_list` on a `NonCallableMock` instance. The annotated type is `_CallList`.
  """

  method_calls: _CallList
  """
  Read `value.method_calls` on a `NonCallableMock` instance. The annotated type is `_CallList`.
  """

  mock_calls: _CallList
  """
  Read `value.mock_calls` on a `NonCallableMock` instance. The annotated type is `_CallList`.
  """

class CallableMixin(Base):
  """
  Extends `Base` for callable mixin. Refer to it as `unittest.mock.CallableMixin` in annotations and type checks.
  """

  side_effect: Any
  """
  Read `value.side_effect` on a `CallableMixin` instance. The annotated type is `Any`.
  """

class Mock(CallableMixin, NonCallableMock):
  """
  * `spec`: This can be either a list of strings or an existing object (a class or instance) that acts as the specification for the mock object. If you pass in an object then a list of strings is formed by calling dir on the object (excluding unsupported magic attributes and methods). Accessing any attribute not in this list will raise an `AttributeError`.
  """

patch: _patcher
"""
`patch` acts as a function decorator, class decorator or a context manager. Inside the body of the function or with statement, the `target` is patched with a `new` object. When the function/with statement exits the patch is undone.
"""

class MagicMixin(Base):
  """
  Extends `Base` for magic mixin. Refer to it as `unittest.mock.MagicMixin` in annotations and type checks.
  """

class NonCallableMagicMock(MagicMixin, NonCallableMock):
  """
  A version of `MagicMock` that isn't callable.
  """

class MagicMock(MagicMixin, Mock):
  """
  MagicMock is a subclass of Mock with default implementations of most of the magic methods. You can use MagicMock without having to configure the magic methods yourself.
  """

class AsyncMockMixin(Base):
  """
  Extends `Base` for async mock mixin. Use `assert_awaited`, `assert_awaited_once`, `assert_awaited_with` and `assert_awaited_once_with` to work with an instance.
  """

  def assert_awaited(self) -> None:
    """
    Assert that the mock was awaited at least once.
    """
    ...

  def assert_awaited_once(self) -> None:
    """
    Assert that the mock was awaited exactly once.
    """
    ...

  def assert_awaited_with(self, *args: Any, **kwargs: Any) -> None:
    """
    Assert that the last await was with the specified arguments.
    """
    ...

  def assert_awaited_once_with(self, *args: Any, **kwargs: Any) -> None:
    """
    Assert that the mock was awaited exactly once and with the specified arguments.
    """
    ...

  def assert_any_await(self, *args: Any, **kwargs: Any) -> None:
    """
    Assert the mock has ever been awaited with the specified arguments.
    """
    ...

  def assert_has_awaits(self, calls: Iterable[_Call], any_order: bool=False) -> None:
    """
    Assert the mock has been awaited with the specified calls. The :attr:`await_args_list` list is checked for the awaits.
    """
    ...

  def assert_not_awaited(self) -> None:
    """
    Assert that the mock was never awaited.
    """
    ...

  def reset_mock(self, *args: Any, **kwargs: Any) -> None:
    """
    See :func:`.Mock.reset_mock()`
    """
    ...

  await_count: int
  """
  Read `value.await_count` on a `AsyncMockMixin` instance. The annotated type is `int`.
  """

  await_args: _Call | None
  """
  Read `value.await_args` on a `AsyncMockMixin` instance. Handle `None` before using the value.
  """

  await_args_list: _CallList
  """
  Read `value.await_args_list` on a `AsyncMockMixin` instance. The annotated type is `_CallList`.
  """

class AsyncMagicMixin(MagicMixin):
  """
  Extends `MagicMixin` for async magic mixin. Refer to it as `unittest.mock.AsyncMagicMixin` in annotations and type checks.
  """

class AsyncMock(AsyncMockMixin, AsyncMagicMixin, Mock):
  """
  Enhance :class:`Mock` with features allowing to mock an async function.
  """

  def reset_mock(self, visited: Any=None, *, return_value: bool=False, side_effect: bool=False) -> None:
    """
    See `Mock.reset_mock`. Also sets `await_count` to 0,
    """
    ...

class MagicProxy(Base):
  """
  Extends `Base` for magic proxy. Use `create_mock` to work with an instance.
  """

  name: str
  """
  Read `value.name` on a `MagicProxy` instance. The annotated type is `str`.
  """

  parent: Any
  """
  Read `value.parent` on a `MagicProxy` instance. The annotated type is `Any`.
  """

  def create_mock(self) -> Any:
    """
    Create mock for `MagicProxy`.
    """
    ...

ANY: _ANY
"""
Reference `unittest.mock.ANY` by name instead of assuming a particular numeric value. Check availability with `hasattr(unittest.mock, 'ANY')` on other platforms.
"""

def create_autospec(spec: Any, spec_set: Any=False, instance: Any=False, _parent: Any | None=None, _name: Any | None=None, *, unsafe: bool=False, **kwargs: Any) -> Any:
  """
  Create a mock object using another object as a spec. Attributes on the mock will use the corresponding attribute on the `spec` object as their spec.
  """
  ...

def mock_open(mock: Any | None=None, read_data: Any='') -> Any:
  """
  A helper function to create a mock to replace the use of `open`. It works for `open` called directly or used as a context manager.
  """
  ...

class PropertyMock(Mock):
  """
  A mock intended to be used as a property, or other descriptor, on a class. `PropertyMock` provides `__get__` and `__set__` methods so you can specify a return value when it is fetched.
  """

class ThreadingMixin(Base):
  """
  Extends `Base` for threading mixin. Use `reset_mock`, `wait_until_called` and `wait_until_any_call_with` to work with an instance.
  """

  DEFAULT_TIMEOUT: float | None
  """
  Declared as `DEFAULT_TIMEOUT = None`. Use the symbolic name because values can differ between platforms or releases.
  """

  def reset_mock(self, visited: Any=None, *, return_value: bool=False, side_effect: bool=False) -> None:
    """
    See :func:`.Mock.reset_mock()`
    """
    ...

  def wait_until_called(self, *, timeout: float | None | _SentinelObject=...) -> None:
    """
    Wait until the mock object is called.
    """
    ...

  def wait_until_any_call_with(self, *args: Any, **kwargs: Any) -> None:
    """
    Wait until the mock object is called with given args.
    """
    ...

class ThreadingMock(ThreadingMixin, MagicMixin, Mock):
  """
  A mock that can be used to wait until on calls happening in a different thread.
  """

def seal(mock: Any) -> None:
  """
  Disable the automatic generation of child mocks.
  """
  ...
