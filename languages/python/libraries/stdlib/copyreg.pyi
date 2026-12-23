"""
Helper to provide extensibility for pickle.
"""

def pickle(ob_type: type[_T], pickle_function: Callable[[_T], str | _Reduce[_T]], constructor_ob: Callable[[_Reduce[_T]], _T] | None=None) -> None:
  """
  Declares that *function* should be used as a "reduction" function for objects of type *type*.  *function* must return either a string or a tuple containing between two and six elements. See the `pickle.Pickler.dispatch_table` for more details on the interface of *function*.
  """
  ...

def constructor(object: Callable[[_Reduce[_T]], _T]) -> None:
  """
  Declares *object* to be a valid constructor.  If *object* is not callable (and hence not valid as a constructor), raises `TypeError`.
  """
  ...

def add_extension(module: Hashable, name: Hashable, code: SupportsInt) -> None:
  """
  Register an extension code.
  """
  ...

def remove_extension(module: Hashable, name: Hashable, code: int) -> None:
  """
  Unregister an extension code. For testing only.
  """
  ...

def clear_extension_cache() -> None:
  """
  Delegates to `_extension_cache.clear()`.
  """
  ...

dispatch_table: _DispatchTableType
"""
Access `copyreg.dispatch_table` as a `_DispatchTableType` value after importing `copyreg`.
"""
