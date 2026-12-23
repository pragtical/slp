"""
Python part of the warnings subsystem.
"""

filters: Sequence[tuple[str, re.Pattern[str] | None, type[Warning] | tuple[type[Warning], ...], re.Pattern[str] | None, int]]
"""
Access `warnings.filters` as a `Sequence[tuple[str, re.Pattern[str] | None, type[Warning] | tuple[type[Warning], ...], re.Pattern[str] | None, int]]` value after importing `warnings`.
"""

def showwarning(message: Warning | str, category: type[Warning], filename: str, lineno: int, file: TextIO | None=None, line: str | None=None) -> None:
  """
  Write a warning to a file.  The default implementation calls `formatwarning(message, category, filename, lineno, line)` and writes the resulting string to *file*, which defaults to `sys.stderr`.  You may replace this function with any callable by assigning to `warnings.showwarning`. *line* is a line of source code to be included in the warning message; if *line* is not supplied, `showwarning` will try to read the line specified by *filename* and *lineno*.
  """
  ...

def formatwarning(message: Warning | str, category: type[Warning], filename: str, lineno: int, line: str | None=None) -> str:
  """
  Format a warning the standard way.  This returns a string which may contain embedded newlines and ends in a newline.  *line* is a line of source code to be included in the warning message; if *line* is not supplied,
  """
  ...

def filterwarnings(action: _ActionKind, message: str='', category: type[Warning]=..., module: str='', lineno: int=0, append: bool=False) -> None:
  """
  Insert an entry into the list of warnings filter specifications.  The entry is inserted at the front by default; if *append* is true, it is inserted at the end.  This checks the types of the arguments, compiles the *message* and *module* regular expressions, and inserts them as a tuple in the list of warnings filters.  Entries closer to the front of the list override entries later in the list, if both match a particular warning.  Omitted arguments default to a value that matches everything.
  """
  ...

def simplefilter(action: _ActionKind, category: type[Warning] | tuple[type[Warning], ...]=..., lineno: int=0, append: bool=False) -> None:
  """
  Insert a simple entry into the list of warnings filter specifications.  The meaning of the function parameters is as for
  """
  ...

def resetwarnings() -> None:
  """
  Reset the warnings filter.  This discards the effect of all previous calls to
  """
  ...

class WarningMessage:
  """
  Represents warning message in `warnings`. Refer to it as `warnings.WarningMessage` in annotations and type checks.
  """

  message: Warning | str
  """
  Read `value.message` on a `WarningMessage` instance. The annotated type is `Warning | str`.
  """

  category: type[Warning]
  """
  Read `value.category` on a `WarningMessage` instance. The annotated type is `type[Warning]`.
  """

  filename: str
  """
  Read `value.filename` on a `WarningMessage` instance. The annotated type is `str`.
  """

  lineno: int
  """
  Read `value.lineno` on a `WarningMessage` instance. The annotated type is `int`.
  """

  file: TextIO | None
  """
  Read `value.file` on a `WarningMessage` instance. Handle `None` before using the value.
  """

  line: str | None
  """
  Read `value.line` on a `WarningMessage` instance. Handle `None` before using the value.
  """

  source: Any | None
  """
  Read `value.source` on a `WarningMessage` instance. Handle `None` before using the value.
  """

  module: str | None
  """
  Read `value.module` on a `WarningMessage` instance. Handle `None` before using the value.
  """

class catch_warnings:
  """
  A context manager that copies and, upon exit, restores the warnings filter and the `showwarning` function. If the *record* argument is `False` (the default) the context manager returns `None` on entry. If *record* is `True`, a list is returned that is progressively populated with objects as seen by a custom
  """

class deprecated:
  """
  Indicate that a class, function or overload is deprecated.
  """

  message: LiteralString
  """
  Read `value.message` on a `deprecated` instance. The annotated type is `LiteralString`.
  """

  category: type[Warning] | None
  """
  Read `value.category` on a `deprecated` instance. Handle `None` before using the value.
  """

  stacklevel: int
  """
  Read `value.stacklevel` on a `deprecated` instance. The annotated type is `int`.
  """

def warn(message: str, category: type[Warning] | None=None, stacklevel: int=1, source: Any | None=None, *, skip_file_prefixes: tuple[str, ...]=()) -> None:
  """
  Issue a warning, or maybe ignore it or raise an exception.  The *category* argument, if given, must be a warning category class; it defaults to `UserWarning`.  Alternatively, *message* can be a `Warning` instance, in which case *category* will be ignored and `message.__class__` will be used. In this case, the message text will be `str(message)`. This function raises an exception if the particular warning issued is changed into an error by the
  """
  ...

def warn(message: Warning, category: Any=None, stacklevel: int=1, source: Any | None=None, *, skip_file_prefixes: tuple[str, ...]=()) -> None:
  """
  Issue a warning, or maybe ignore it or raise an exception.  The *category* argument, if given, must be a warning category class; it defaults to `UserWarning`.  Alternatively, *message* can be a `Warning` instance, in which case *category* will be ignored and `message.__class__` will be used. In this case, the message text will be `str(message)`. This function raises an exception if the particular warning issued is changed into an error by the
  """
  ...

def warn(message: str, category: type[Warning] | None=None, stacklevel: int=1, source: Any | None=None) -> None:
  """
  Issue a warning, or maybe ignore it or raise an exception.  The *category* argument, if given, must be a warning category class; it defaults to `UserWarning`.  Alternatively, *message* can be a `Warning` instance, in which case *category* will be ignored and `message.__class__` will be used. In this case, the message text will be `str(message)`. This function raises an exception if the particular warning issued is changed into an error by the
  """
  ...

def warn(message: Warning, category: Any=None, stacklevel: int=1, source: Any | None=None) -> None:
  """
  Issue a warning, or maybe ignore it or raise an exception.  The *category* argument, if given, must be a warning category class; it defaults to `UserWarning`.  Alternatively, *message* can be a `Warning` instance, in which case *category* will be ignored and `message.__class__` will be used. In this case, the message text will be `str(message)`. This function raises an exception if the particular warning issued is changed into an error by the
  """
  ...

def warn_explicit(message: str, category: type[Warning], filename: str, lineno: int, module: str | None=..., registry: dict[str | tuple[str, type[Warning], int], int] | None=None, module_globals: dict[str, Any] | None=None, source: Any | None=None) -> None:
  """
  This is a low-level interface to the functionality of `warn`, passing in explicitly the message, category, filename and line number, and optionally other arguments. *message* must be a string and *category* a subclass of `Warning` or *message* may be a `Warning` instance, in which case *category* will be ignored.
  """
  ...

def warn_explicit(message: Warning, category: Any, filename: str, lineno: int, module: str | None=None, registry: dict[str | tuple[str, type[Warning], int], int] | None=None, module_globals: dict[str, Any] | None=None, source: Any | None=None) -> None:
  """
  This is a low-level interface to the functionality of `warn`, passing in explicitly the message, category, filename and line number, and optionally other arguments. *message* must be a string and *category* a subclass of `Warning` or *message* may be a `Warning` instance, in which case *category* will be ignored.
  """
  ...
