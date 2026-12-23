"""
Utilities needed to emulate Python's interactive interpreter.
"""

class InteractiveInterpreter:
  """
  Base class for InteractiveConsole.
  """

  locals: dict[str, Any]
  """
  Read `value.locals` on a `InteractiveInterpreter` instance. The annotated type is `dict[str, Any]`.
  """

  compile: CommandCompiler
  """
  Read `value.compile` on a `InteractiveInterpreter` instance. The annotated type is `CommandCompiler`.
  """

  def runsource(self, source: str, filename: str='<input>', symbol: str='single') -> bool:
    """
    Compile and run some source in the interpreter.
    """
    ...

  def runcode(self, code: CodeType) -> None:
    """
    Execute a code object.
    """
    ...

  def showsyntaxerror(self, filename: str | None=None, *, source: str='') -> None:
    """
    Display the syntax error that just occurred.
    """
    ...

  def showsyntaxerror(self, filename: str | None=None) -> None:
    """
    Display the syntax error that just occurred.
    """
    ...

  def showtraceback(self) -> None:
    """
    Display the exception that just occurred.
    """
    ...

  def write(self, data: str) -> None:
    """
    Write a string.
    """
    ...

class InteractiveConsole(InteractiveInterpreter):
  """
  Closely emulate the behavior of the interactive Python interpreter.
  """

  buffer: list[str]
  """
  Read `value.buffer` on a `InteractiveConsole` instance. The annotated type is `list[str]`.
  """

  filename: str
  """
  Read `value.filename` on a `InteractiveConsole` instance. The annotated type is `str`.
  """

  local_exit: bool
  """
  Read `value.local_exit` on a `InteractiveConsole` instance. The annotated type is `bool`.
  """

  def push(self, line: str, filename: str | None=None) -> bool:
    """
    Push a line to the interpreter.
    """
    ...

  def push(self, line: str) -> bool:
    """
    Push a line to the interpreter.
    """
    ...

  def interact(self, banner: str | None=None, exitmsg: str | None=None) -> None:
    """
    Closely emulate the interactive Python console.
    """
    ...

  def resetbuffer(self) -> None:
    """
    Reset the input buffer.
    """
    ...

  def raw_input(self, prompt: str='') -> str:
    """
    Write a prompt and read a line.
    """
    ...

def interact(banner: str | None=None, readfunc: Callable[[str], str] | None=None, local: dict[str, Any] | None=None, exitmsg: str | None=None, local_exit: bool=False) -> None:
  """
  Closely emulate the interactive Python interpreter.
  """
  ...

def interact(banner: str | None=None, readfunc: Callable[[str], str] | None=None, local: dict[str, Any] | None=None, exitmsg: str | None=None) -> None:
  """
  Closely emulate the interactive Python interpreter.
  """
  ...

def compile_command(source: str, filename: str='<input>', symbol: str='single', flags: int=0) -> CodeType | None:
  """
  This function is useful for programs that want to emulate Python's interpreter main loop (a.k.a. the read-eval-print loop).  The tricky part is to determine when the user has entered an incomplete command that can be completed by entering more text (as opposed to a complete command or a syntax error).  This function *almost* always makes the same decision as the real interpreter main loop.
  """
  ...

def compile_command(source: str, filename: str='<input>', symbol: str='single') -> CodeType | None:
  """
  This function is useful for programs that want to emulate Python's interpreter main loop (a.k.a. the read-eval-print loop).  The tricky part is to determine when the user has entered an incomplete command that can be completed by entering more text (as opposed to a complete command or a syntax error).  This function *almost* always makes the same decision as the real interpreter main loop.
  """
  ...
