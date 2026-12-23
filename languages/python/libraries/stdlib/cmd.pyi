"""
A generic class to build line-oriented command interpreters.
"""

PROMPT: str
"""
Declared as `PROMPT = '(Cmd) '`. Use the symbolic name because values can differ between platforms or releases.
"""

IDENTCHARS: LiteralString
"""
Reference `cmd.IDENTCHARS` by name instead of assuming a particular numeric value. Check availability with `hasattr(cmd, 'IDENTCHARS')` on other platforms.
"""

class Cmd:
  """
  A simple framework for writing line-oriented command interpreters.
  """

  prompt: str
  """
  The prompt issued to solicit input.
  """

  identchars: str
  """
  The string of characters accepted for the command prefix.
  """

  ruler: str
  """
  The character used to draw separator lines under the help-message headers.  If empty, no ruler line is drawn.  It defaults to `'='`.
  """

  lastcmd: str
  """
  The last nonempty command prefix seen.
  """

  intro: Any | None
  """
  A string to issue as an intro or banner.  May be overridden by giving the
  """

  doc_leader: str
  """
  Read `value.doc_leader` on a `Cmd` instance. The annotated type is `str`.
  """

  doc_header: str
  """
  The header to issue if the help output has a section for documented commands.
  """

  misc_header: str
  """
  Read `value.misc_header` on a `Cmd` instance. The annotated type is `str`.
  """

  undoc_header: str
  """
  Read `value.undoc_header` on a `Cmd` instance. The annotated type is `str`.
  """

  nohelp: str
  """
  Read `value.nohelp` on a `Cmd` instance. The annotated type is `str`.
  """

  use_rawinput: bool
  """
  A flag, defaulting to true.  If true, cmdloop` uses `input` to display a prompt and read the next command; if false, :data:`sys.stdout.write() and sys.stdin.readline() are used. (This means that by importing
  """

  stdin: IO[str]
  """
  Read `value.stdin` on a `Cmd` instance. The annotated type is `IO[str]`.
  """

  stdout: IO[str]
  """
  Read `value.stdout` on a `Cmd` instance. The annotated type is `IO[str]`.
  """

  cmdqueue: list[str]
  """
  A list of queued input lines.  The cmdqueue list is checked in
  """

  completekey: str
  """
  Read `value.completekey` on a `Cmd` instance. The annotated type is `str`.
  """

  old_completer: Callable[[str, int], str | None] | None
  """
  Read `value.old_completer` on a `Cmd` instance. Handle `None` before using the value.
  """

  def cmdloop(self, intro: Any | None=None) -> None:
    """
    Repeatedly issue a prompt, accept input, parse an initial prefix off the received input, and dispatch to action methods, passing them the remainder of the line as argument.
    """
    ...

  def precmd(self, line: str) -> str:
    """
    Hook method executed just before the command line is interpreted, but after the input prompt is generated and issued.
    """
    ...

  def postcmd(self, stop: bool, line: str) -> bool:
    """
    Hook method executed just after a command dispatch is finished.
    """
    ...

  def preloop(self) -> None:
    """
    Hook method executed once when the cmdloop() method is called.
    """
    ...

  def postloop(self) -> None:
    """
    Hook method executed once when the cmdloop() method is about to return.
    """
    ...

  def parseline(self, line: str) -> tuple[str | None, str | None, str]:
    """
    Parse the line into a command name and a string containing the arguments. Returns a tuple containing (command, args, line). 'command' and 'args' may be None if the line couldn't be parsed.
    """
    ...

  def onecmd(self, line: str) -> bool:
    """
    Interpret the argument as though it had been typed in response to the prompt.
    """
    ...

  def emptyline(self) -> bool:
    """
    Called when an empty line is entered in response to the prompt.
    """
    ...

  def default(self, line: str) -> None:
    """
    Called on an input line when the command prefix is not recognized.
    """
    ...

  def completedefault(self, *ignored: Any) -> list[str]:
    """
    Method called to complete an input line when no command-specific complete_*() method is available.
    """
    ...

  def completenames(self, text: str, *ignored: Any) -> list[str]:
    """
    Completenames using `Cmd`. The result is returned as `list[str]`.
    """
    ...

  completion_matches: list[str] | None
  """
  Read `value.completion_matches` on a `Cmd` instance. Handle `None` before using the value.
  """

  def complete(self, text: str, state: int) -> list[str] | None:
    """
    Return the next possible completion for 'text'.
    """
    ...

  def get_names(self) -> list[str]:
    """
    Returns `dir(self.__class__)`.
    """
    ...

  def complete_help(self, *args: Any) -> list[str]:
    """
    Complete help using `Cmd`. The result is returned as `list[str]`.
    """
    ...

  def do_help(self, arg: str) -> bool | None:
    """
    List available commands with "help" or detailed help with "help cmd".
    """
    ...

  def print_topics(self, header: str, cmds: list[str] | None, cmdlen: Any, maxcol: int) -> None:
    """
    Display topics for `Cmd`.
    """
    ...

  def columnize(self, list: list[str] | None, displaywidth: int=80) -> None:
    """
    Display a list of strings as a compact set of columns.
    """
    ...
