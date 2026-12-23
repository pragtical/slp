"""
allow programmer to define multiple exit functions to be executed upon normal program termination.
"""

def register(func: Callable[_P, _T], /, *args: _P.args, **kwargs: _P.kwargs) -> Callable[_P, _T]:
  """
  Register *func* as an exit handler. Any optional arguments that are to be passed to *func* must be passed as arguments to `register`. It is possible to register the same function and arguments more than once.
  """
  ...

def unregister(func: Callable[..., object], /) -> None:
  """
  Remove *func* from the list of exit handlers.
  """
  ...
