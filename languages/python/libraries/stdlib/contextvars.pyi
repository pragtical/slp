"""
Import `contextvars` to access `Context`, `ContextVar`, `Token`, `copy_context`.
"""

class Context:
  """
  A mapping of ContextVars to their values.
  """

  def get(self, key: ContextVar[_T], default: None=None, /) -> _T | None:
    """
    Return the value for *var* if *var* has the value in the context object.  Return *default* otherwise.  If *default* is not given, return `None`.
    """
    ...

  def get(self, key: ContextVar[_T], default: _T, /) -> _T:
    """
    Return the value for *var* if *var* has the value in the context object.  Return *default* otherwise.  If *default* is not given, return `None`.
    """
    ...

  def get(self, key: ContextVar[_T], default: _D, /) -> _T | _D:
    """
    Return the value for *var* if *var* has the value in the context object.  Return *default* otherwise.  If *default* is not given, return `None`.
    """
    ...

  def run(self, callable: Callable[_P, _T], *args: _P.args, **kwargs: _P.kwargs) -> _T:
    """
    Enters the Context, executes `callable(*args, **kwargs)`, then exits the Context.  Returns *callable*'s return value, or propagates an exception if one occurred.
    """
    ...

  def copy(self) -> Context:
    """
    Return a shallow copy of the context object.
    """
    ...

class ContextVar:
  """
  Use `contextvars.ContextVar` in annotations or in `isinstance(value, contextvars.ContextVar)` for runtime classes.
  """

  name: str
  """
  The name of the variable.  This is a read-only property.
  """

  def get(self) -> _T:
    """
    Return a value for the context variable for the current context.
    """
    ...

  def get(self, default: _T, /) -> _T:
    """
    Return a value for the context variable for the current context.
    """
    ...

  def get(self, default: _D, /) -> _D | _T:
    """
    Return a value for the context variable for the current context.
    """
    ...

  def set(self, value: _T, /) -> Token[_T]:
    """
    Call to set a new value for the context variable in the current context.
    """
    ...

  def reset(self, token: Token[_T], /) -> None:
    """
    Reset the context variable to the value it had before the
    """
    ...

class Token:
  """
  *Token* objects are returned by the `ContextVar.set` method. They can be passed to the `ContextVar.reset` method to revert the value of the variable to what it was before the corresponding *set*. A single token cannot reset a context variable more than once.
  """

  var: ContextVar[_T]
  """
  A read-only property.  Points to the `ContextVar` object that created the token.
  """

  old_value: Any
  """
  A read-only property.  Set to the value the variable had before the `ContextVar.set` method call that created the token. It points to `Token.MISSING` if the variable was not set before the call.
  """

  MISSING: ClassVar[object]
  """
  A marker object used by `Token.old_value`.
  """

def copy_context() -> Context:
  """
  Returns a copy of the current `contextvars.Context` object.
  """
  ...
