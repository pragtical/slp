"""
Removed in Python 3.13. More comprehensive traceback formatting for Python scripts.
"""

def reset() -> str:
  """
  Return a string that resets the CGI and browser to a known state.
  """
  ...

def small(text: str) -> str:
  """
  Small for `cgitb`. Call `cgitb.small(text)`.
  """
  ...

def strong(text: str) -> str:
  """
  Strong for `cgitb`. Call `cgitb.strong(text)`.
  """
  ...

def grey(text: str) -> str:
  """
  Grey for `cgitb`. Call `cgitb.grey(text)`.
  """
  ...

def lookup(name: str, frame: FrameType, locals: dict[str, Any]) -> tuple[str | None, Any]:
  """
  Find the value for a given name in the given environment.
  """
  ...

def scanvars(reader: Callable[[], bytes], frame: FrameType, locals: dict[str, Any]) -> list[tuple[str, str | None, Any]]:
  """
  Scan one logical line of Python and look up values of variables used.
  """
  ...

def html(einfo: OptExcInfo, context: int=5) -> str:
  """
  Return a nice HTML document describing a given traceback.
  """
  ...

def text(einfo: OptExcInfo, context: int=5) -> str:
  """
  Return a plain text document describing a given traceback.
  """
  ...

class Hook:
  """
  A hook to replace sys.excepthook that shows tracebacks in HTML.
  """

  def handle(self, info: OptExcInfo | None=None) -> None:
    """
    Handle for `Hook`. For a `Hook` instance, call `obj.handle(info)`.
    """
    ...

def handler(info: OptExcInfo | None=None) -> None:
  """
  Handler for `cgitb`. Call `cgitb.handler(info)`.
  """
  ...

def enable(display: int=1, logdir: StrOrBytesPath | None=None, context: int=5, format: str='html') -> None:
  """
  Install an exception handler that formats tracebacks as HTML.
  """
  ...
