"""
Subinterpreters High Level Module.
"""

class ExecutionFailed(InterpreterError):
  """
  An unhandled exception happened during execution.
  """

  excinfo: types.SimpleNamespace
  """
  A basic snapshot of the exception raised in the other interpreter.
  """

def create() -> Interpreter:
  """
  Return a new (idle) Python interpreter.
  """
  ...

def list_all() -> list[Interpreter]:
  """
  Return all existing interpreters.
  """
  ...

def get_current() -> Interpreter:
  """
  Return the currently running interpreter.
  """
  ...

def get_main() -> Interpreter:
  """
  Return the main interpreter.
  """
  ...

class Interpreter:
  """
  A single Python interpreter.
  """

  id: int
  """
  Returns `self._id`.
  """

  whence: Literal['unknown', 'runtime init', 'legacy C-API', 'C-API', 'cross-interpreter C-API', '_interpreters module']
  """
  Returns `self._WHENCE_TO_STR[self._whence]`.
  """

  def is_running(self) -> bool:
    """
    Return whether or not the identified interpreter is running.
    """
    ...

  def close(self) -> None:
    """
    Finalize and destroy the interpreter.
    """
    ...

  def prepare_main(self, ns: _SharedDict | None=None, /, **kwargs: Any) -> None:
    """
    Bind the given values into the interpreter's __main__.
    """
    ...

  def exec(self, code: str | types.CodeType | Callable[[], object], /) -> None:
    """
    Run the given source code in the interpreter.
    """
    ...

  def call(self, callable: Callable[_P, _R], /, *args: _P.args, **kwargs: _P.kwargs) -> _R:
    """
    Call the object in the interpreter with given args/kwargs.
    """
    ...

  def call_in_thread(self, callable: Callable[_P, object], /, *args: _P.args, **kwargs: _P.kwargs) -> threading.Thread:
    """
    Return a new thread that calls the object in the interpreter.
    """
    ...

class InterpreterError(Exception):
  """
  This exception, a subclass of `Exception`, is raised when an interpreter-related error happens.
  """

class InterpreterNotFoundError(InterpreterError):
  """
  This exception, a subclass of `InterpreterError`, is raised when the targeted interpreter no longer exists.
  """

class NotShareableError(ValueError):
  """
  This exception, a subclass of `TypeError`, is raised when an object cannot be sent to another interpreter.
  """

def is_shareable(obj: object) -> bool:
  """
  Call `concurrent.interpreters.is_shareable(obj)`. The annotated result is `bool`.
  """
  ...

class Queue:
  """
  A wrapper around a low-level, cross-interpreter queue, which implements all the methods of `queue.Queue` except for
  """

  id: int
  """
  Read `value.id` on a `Queue` instance. The annotated type is `int`.
  """

  unbounditems: _AnyUnbound
  """
  Read `value.unbounditems` on a `Queue` instance. The annotated type is `_AnyUnbound`.
  """

  maxsize: int
  """
  Read `value.maxsize` on a `Queue` instance. The annotated type is `int`.
  """

  def empty(self) -> bool:
    """
    Return `True` if the queue is empty, `False` otherwise.
    """
    ...

  def full(self) -> bool:
    """
    Return `True` if the queue is full, `False` otherwise.
    """
    ...

  def qsize(self) -> int:
    """
    Return the number of items in the queue.
    """
    ...

  def put(self, obj: object, block: bool=True, timeout: SupportsIndex | None=None, *, unbounditems: _AnyUnbound | None=None, _delay: float=0.01) -> None:
    """
    Put *obj* into the queue.  If optional args *block* is true and *timeout* is `None` (the default), block if necessary until a free slot is available.  If *timeout* is a positive number, it blocks at most *timeout* seconds and raises the `QueueFull` exception if no free slot was available within that time.  Otherwise (*block* is false), put an object on the queue if a free slot is immediately available, else raise the `QueueFull` exception (*timeout* is ignored in that case).
    """
    ...

  def put(self, obj: object, timeout: SupportsIndex | None=None, *, unbounditems: _AnyUnbound | None=None, _delay: float=0.01) -> None:
    """
    Put *obj* into the queue.  If optional args *block* is true and *timeout* is `None` (the default), block if necessary until a free slot is available.  If *timeout* is a positive number, it blocks at most *timeout* seconds and raises the `QueueFull` exception if no free slot was available within that time.  Otherwise (*block* is false), put an object on the queue if a free slot is immediately available, else raise the `QueueFull` exception (*timeout* is ignored in that case).
    """
    ...

  def put_nowait(self, obj: object, *, unbounditems: _AnyUnbound | None=None) -> None:
    """
    Equivalent to `put(obj, block=False)`.
    """
    ...

  def get(self, block: bool=True, timeout: SupportsIndex | None=None, *, _delay: float=0.01) -> object:
    """
    Remove and return an object from the queue.  If optional args *block* is true and *timeout* is `None` (the default), block if necessary until an object is available.  If *timeout* is a positive number, it blocks at most *timeout* seconds and raises the `QueueEmpty` exception if no object was available within that time.  Otherwise (*block* is false), return an object if one is immediately available, else raise the `QueueEmpty` exception (*timeout* is ignored in that case).
    """
    ...

  def get(self, timeout: SupportsIndex | None=None, *, _delay: float=0.01) -> object:
    """
    Remove and return an object from the queue.  If optional args *block* is true and *timeout* is `None` (the default), block if necessary until an object is available.  If *timeout* is a positive number, it blocks at most *timeout* seconds and raises the `QueueEmpty` exception if no object was available within that time.  Otherwise (*block* is false), return an object if one is immediately available, else raise the `QueueEmpty` exception (*timeout* is ignored in that case).
    """
    ...

  def get_nowait(self) -> object:
    """
    Equivalent to `get(block=False)`.
    """
    ...

class QueueEmpty(QueueError):
  """
  This exception, a subclass of `queue.Empty`, is raised from
  """

class QueueFull(QueueError):
  """
  This exception, a subclass of `queue.Full`, is raised from
  """
