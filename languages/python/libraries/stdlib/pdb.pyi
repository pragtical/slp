"""
The Python Debugger Pdb =======================
"""

line_prefix: str
"""
Access `pdb.line_prefix` as a `str` value after importing `pdb`.
"""

class Restart(Exception):
  """
  Causes a debugger to be restarted for the debugged python program.
  """

def run(statement: str | ReadableBuffer | CodeType, globals: dict[str, Any] | None=None, locals: Mapping[str, object] | None=None) -> None:
  """
  Execute the *statement* (given as a string or a code object) under debugger control.
  """
  ...

def runctx(statement: str | ReadableBuffer | CodeType, globals: dict[str, Any], locals: Mapping[str, object]) -> None:
  """
  Delegates to `run(statement, globals, locals)`.
  """
  ...

def runeval(expression: str | ReadableBuffer | CodeType, globals: dict[str, Any] | None=None, locals: Mapping[str, object] | None=None) -> Any:
  """
  Evaluate the *expression* (given as a string or a code object) under debugger control.
  """
  ...

def runcall(func: Callable[_P, _T], *args: _P.args, **kwds: _P.kwargs) -> _T | None:
  """
  Call the function (a function or method object, not a string) with the given arguments.
  """
  ...

def set_default_backend(backend: _Backend) -> None:
  """
  Set the default backend to use for Pdb instances.
  """
  ...

def get_default_backend() -> _Backend:
  """
  Get the default backend to use for Pdb instances.
  """
  ...

def set_trace(*, header: str | None=None, commands: Iterable[str] | None=None) -> None:
  """
  Enter the debugger at the calling stack frame.
  """
  ...

async def set_trace_async(*, header: str | None=None, commands: Iterable[str] | None=None) -> None:
  """
  Enter the debugger at the calling stack frame, but in async mode.
  """
  ...

def set_trace(*, header: str | None=None) -> None:
  """
  Enter the debugger at the calling stack frame.
  """
  ...

def post_mortem(t: TracebackType | None=None) -> None:
  """
  Enter post-mortem debugging of the given *traceback*, or *exception* object.
  """
  ...

def pm() -> None:
  """
  Enter post-mortem debugging of the traceback found in sys.last_exc.
  """
  ...

class Pdb(Bdb, Cmd):
  """
  Generic Python debugger base class.
  """

  commands_resuming: ClassVar[list[str]]
  """
  Class attribute. Access it on the class with `pdb.Pdb.commands_resuming`.
  """

  MAX_CHAINED_EXCEPTION_DEPTH: int
  """
  Declared as `MAX_CHAINED_EXCEPTION_DEPTH = 999`. Use the symbolic name because values can differ between platforms or releases.
  """

  aliases: dict[str, str]
  """
  Read `value.aliases` on a `Pdb` instance. The annotated type is `dict[str, str]`.
  """

  mainpyfile: str
  """
  Read `value.mainpyfile` on a `Pdb` instance. The annotated type is `str`.
  """

  rcLines: list[str]
  """
  Read `value.rcLines` on a `Pdb` instance. The annotated type is `list[str]`.
  """

  commands: dict[int, list[str]]
  """
  Read `value.commands` on a `Pdb` instance. The annotated type is `dict[int, list[str]]`.
  """

  commands_doprompt: dict[int, bool]
  """
  Read `value.commands_doprompt` on a `Pdb` instance. The annotated type is `dict[int, bool]`.
  """

  commands_silent: dict[int, bool]
  """
  Read `value.commands_silent` on a `Pdb` instance. The annotated type is `dict[int, bool]`.
  """

  commands_defining: bool
  """
  Read `value.commands_defining` on a `Pdb` instance. The annotated type is `bool`.
  """

  commands_bnum: int | None
  """
  Read `value.commands_bnum` on a `Pdb` instance. Handle `None` before using the value.
  """

  lineno: int | None
  """
  Read `value.lineno` on a `Pdb` instance. Handle `None` before using the value.
  """

  stack: list[tuple[FrameType, int]]
  """
  Read `value.stack` on a `Pdb` instance. The annotated type is `list[tuple[FrameType, int]]`.
  """

  curindex: int
  """
  Read `value.curindex` on a `Pdb` instance. The annotated type is `int`.
  """

  curframe: FrameType | None
  """
  Read `value.curframe` on a `Pdb` instance. Handle `None` before using the value.
  """

  curframe_locals: Mapping[str, Any]
  """
  Returns `self.curframe.f_locals`.
  """

  def curframe_locals(self, value: Mapping[str, Any]) -> None:
    """
    Returns `self.curframe.f_locals`.
    """
    ...

  curframe_locals: Mapping[str, Any]
  """
  Returns `self.curframe.f_locals`.
  """

  mode: _Mode | None
  """
  Read `value.mode` on a `Pdb` instance. Handle `None` before using the value.
  """

  colorize: bool
  """
  Read `value.colorize` on a `Pdb` instance. The annotated type is `bool`.
  """

  def set_trace(self, frame: FrameType | None=None, *, commands: Iterable[str] | None=None) -> None:
    """
    Start debugging from frame.
    """
    ...

  async def set_trace_async(self, frame: FrameType | None=None, *, commands: Iterable[str] | None=None) -> None:
    """Call `await obj.set_trace_async(frame, commands)` on a `Pdb` instance. The operation returns no value."""
    ...

  def forget(self) -> None:
    """
    Forget using `Pdb`. Use `pdb.Pdb.forget` from `pdb`.
    """
    ...

  def setup(self, f: FrameType | None, tb: TracebackType | None) -> None:
    """
    Setup for `Pdb`. For a `Pdb` instance, call `obj.setup(f, tb)`.
    """
    ...

  def execRcLines(self) -> None:
    """
    Exec rc lines using `Pdb`. Use `pdb.Pdb.execRcLines` from `pdb`.
    """
    ...

  user_opcode: Bdb.user_line
  """
  Declared as `user_opcode = Bdb.user_line`.
  """

  def bp_commands(self, frame: FrameType) -> bool:
    """
    Call every command that was set for the current active breakpoint (if there is one).
    """
    ...

  def interaction(self, frame: FrameType | None, tb_or_exc: TracebackType | BaseException | None) -> None:
    """
    Interaction for `Pdb`. For a `Pdb` instance, call `obj.interaction(frame, tb_or_exc)`.
    """
    ...

  def interaction(self, frame: FrameType | None, traceback: TracebackType | None) -> None:
    """
    Interaction for `Pdb`. For a `Pdb` instance, call `obj.interaction(frame, traceback)`.
    """
    ...

  def displayhook(self, obj: object) -> None:
    """
    Custom displayhook for the exec in default(), which prevents assignment of the _ variable in the builtins.
    """
    ...

  def handle_command_def(self, line: str) -> bool:
    """
    Handles one command line during command list definition.
    """
    ...

  def defaultFile(self) -> str:
    """
    Produce a reasonable default.
    """
    ...

  def lineinfo(self, identifier: str) -> tuple[None, None, None] | tuple[str, str, int]:
    """
    Lineinfo for `Pdb`. For a `Pdb` instance, call `obj.lineinfo(identifier)`.
    """
    ...

  def checkline(self, filename: str, lineno: int, module_globals: _ModuleGlobals | None=None) -> int:
    """
    Check whether specified line seems to be executable.
    """
    ...

  def checkline(self, filename: str, lineno: int) -> int:
    """
    Check whether specified line seems to be executable.
    """
    ...

  def print_stack_trace(self, count: int | None=None) -> None:
    """
    Display stack trace for `Pdb`.
    """
    ...

  def print_stack_trace(self) -> None:
    """
    Display stack trace for `Pdb`.
    """
    ...

  def print_stack_entry(self, frame_lineno: tuple[FrameType, int], prompt_prefix: str | None=None) -> None:
    """
    Display stack entry for `Pdb`.
    """
    ...

  def print_stack_entry(self, frame_lineno: tuple[FrameType, int], prompt_prefix: str='\n-> ') -> None:
    """
    Display stack entry for `Pdb`.
    """
    ...

  def lookupmodule(self, filename: str) -> str | None:
    """
    Helper function for break/clear parsing -- may be overridden.
    """
    ...

  def complete_multiline_names(self, text: str, line: str, begidx: int, endidx: int) -> list[str]:
    """
    Suggest completions for the debugger’s `multiline_names` command using the current input line and cursor range.
    """
    ...

  def completedefault(self, text: str, line: str, begidx: int, endidx: int) -> list[str]:
    """
    Method called to complete an input line when no command-specific complete_*() method is available.
    """
    ...

  def do_commands(self, arg: str) -> bool | None:
    """
    (Pdb) commands [bpnumber] (com) ... (com) end (Pdb)
    """
    ...

  def do_break(self, arg: str, temporary: bool=False) -> bool | None:
    """
    b(reak) [ ([filename:]lineno | function) [, condition] ]
    """
    ...

  def do_break(self, arg: str, temporary: bool | Literal[0, 1]=0) -> bool | None:
    """
    b(reak) [ ([filename:]lineno | function) [, condition] ]
    """
    ...

  def do_tbreak(self, arg: str) -> bool | None:
    """
    tbreak [ ([filename:]lineno | function) [, condition] ]
    """
    ...

  def do_enable(self, arg: str) -> bool | None:
    """
    enable bpnumber [bpnumber ...]
    """
    ...

  def do_disable(self, arg: str) -> bool | None:
    """
    disable bpnumber [bpnumber ...]
    """
    ...

  def do_condition(self, arg: str) -> bool | None:
    """
    condition bpnumber [condition]
    """
    ...

  def do_ignore(self, arg: str) -> bool | None:
    """
    ignore bpnumber [count]
    """
    ...

  def do_clear(self, arg: str) -> bool | None:
    """
    cl(ear) [filename:lineno | bpnumber ...]
    """
    ...

  def do_where(self, arg: str) -> bool | None:
    """
    w(here) [count]
    """
    ...

  def do_exceptions(self, arg: str) -> bool | None:
    """
    exceptions [number]
    """
    ...

  def do_up(self, arg: str) -> bool | None:
    """
    Move the current frame count (default one) levels up in the stack trace (to an older frame).
    """
    ...

  def do_down(self, arg: str) -> bool | None:
    """
    d(own) [count]
    """
    ...

  def do_until(self, arg: str) -> bool | None:
    """
    unt(il) [lineno]
    """
    ...

  def do_step(self, arg: str) -> bool | None:
    """
    Execute the current line, stop at the first possible occasion (either in a function that is called or in the current function).
    """
    ...

  def do_next(self, arg: str) -> bool | None:
    """
    Continue execution until the next line in the current function is reached or it returns.
    """
    ...

  def do_run(self, arg: str) -> bool | None:
    """
    run [args...]
    """
    ...

  def do_return(self, arg: str) -> bool | None:
    """
    Continue execution until the current function returns.
    """
    ...

  def do_continue(self, arg: str) -> bool | None:
    """
    Continue execution, only stop when a breakpoint is encountered.
    """
    ...

  def do_jump(self, arg: str) -> bool | None:
    """
    j(ump) lineno
    """
    ...

  def do_debug(self, arg: str) -> bool | None:
    """
    Enter a recursive debugger that steps through the code argument (which is an arbitrary expression or statement to be executed in the current environment).
    """
    ...

  def do_quit(self, arg: str) -> bool | None:
    """
    q(uit) | exit
    """
    ...

  def do_EOF(self, arg: str) -> bool | None:
    """
    Handles the receipt of EOF as a command.
    """
    ...

  def do_args(self, arg: str) -> bool | None:
    """
    Print the argument list of the current function.
    """
    ...

  def do_retval(self, arg: str) -> bool | None:
    """
    Print the return value for the last return of a function.
    """
    ...

  def do_p(self, arg: str) -> bool | None:
    """
    Print the value of the expression.
    """
    ...

  def do_pp(self, arg: str) -> bool | None:
    """
    pp expression
    """
    ...

  def do_list(self, arg: str) -> bool | None:
    """
    l(ist) [first[, last] | .]
    """
    ...

  def do_whatis(self, arg: str) -> bool | None:
    """
    whatis expression
    """
    ...

  def do_alias(self, arg: str) -> bool | None:
    """
    alias [name [command]]
    """
    ...

  def do_unalias(self, arg: str) -> bool | None:
    """
    Delete the specified alias.
    """
    ...

  def do_help(self, arg: str) -> bool | None:
    """
    Without argument, print the list of available commands. With a command name as argument, print help about that command. "help pdb" shows the full pdb documentation. "help exec" gives help on the ! command.
    """
    ...

  do_b: do_break
  """
  Declared as `do_b = do_break`.
  """

  do_cl: do_clear
  """
  Declared as `do_cl = do_clear`.
  """

  do_w: do_where
  """
  Declared as `do_w = do_where`.
  """

  do_bt: do_where
  """
  Declared as `do_bt = do_where`.
  """

  do_u: do_up
  """
  Declared as `do_u = do_up`.
  """

  do_d: do_down
  """
  Declared as `do_d = do_down`.
  """

  do_unt: do_until
  """
  Declared as `do_unt = do_until`.
  """

  do_s: do_step
  """
  Declared as `do_s = do_step`.
  """

  do_n: do_next
  """
  Declared as `do_n = do_next`.
  """

  do_restart: do_run
  """
  Declared as `do_restart = do_run`.
  """

  do_r: do_return
  """
  Declared as `do_r = do_return`.
  """

  do_c: do_continue
  """
  Declared as `do_c = do_continue`.
  """

  do_cont: do_continue
  """
  Declared as `do_cont = do_continue`.
  """

  do_j: do_jump
  """
  Declared as `do_j = do_jump`.
  """

  do_q: do_quit
  """
  Declared as `do_q = do_quit`.
  """

  do_exit: do_quit
  """
  Declared as `do_exit = do_quit`.
  """

  do_a: do_args
  """
  Declared as `do_a = do_args`.
  """

  do_rv: do_retval
  """
  Declared as `do_rv = do_retval`.
  """

  do_l: do_list
  """
  Declared as `do_l = do_list`.
  """

  do_h: do_help
  """
  Declared as `do_h = do_help`.
  """

  def help_exec(self) -> None:
    """
    (!) statement
    """
    ...

  def help_pdb(self) -> None:
    """
    Delegates to `help()`.
    """
    ...

  def sigint_handler(self, signum: signal.Signals, frame: FrameType) -> None:
    """
    Interrupt the running program and arrange for the debugger to regain control on the next trace event.
    """
    ...

  def message(self, msg: str, end: str='\n') -> None:
    """
    Delegates to `print(msg, end=end, file=self.stdout)`.
    """
    ...

  def message(self, msg: str) -> None:
    """
    Delegates to `print(msg, end=end, file=self.stdout)`.
    """
    ...

  def error(self, msg: str) -> None:
    """
    Delegates to `print('***', msg, file=self.stdout)`.
    """
    ...

  def completenames(self, text: str, line: str, begidx: int, endidx: int) -> list[str]:
    """
    Completenames for `Pdb`. For a `Pdb` instance, call `obj.completenames(text, line, begidx, endidx)`.
    """
    ...

  def set_convenience_variable(self, frame: FrameType, name: str, value: Any) -> None:
    """
    Set convenience variable for `Pdb`.
    """
    ...

  rlcompleter: type[Completer]
  """
  Return the `Completer` class from `rlcompleter`, while avoiding the side effects of changing the completer from `import rlcompleter`.
  """

  def do_display(self, arg: str) -> bool | None:
    """
    display [expression]
    """
    ...

  def do_interact(self, arg: str) -> bool | None:
    """
    Start an interactive interpreter whose global namespace contains all the (global and local) names found in the current scope.
    """
    ...

  def do_longlist(self, arg: str) -> bool | None:
    """
    ll | longlist
    """
    ...

  def do_source(self, arg: str) -> bool | None:
    """
    source expression
    """
    ...

  def do_undisplay(self, arg: str) -> bool | None:
    """
    undisplay [expression]
    """
    ...

  do_ll: do_longlist
  """
  Declared as `do_ll = do_longlist`.
  """

  def complete_undisplay(self, text: str, line: str, begidx: int, endidx: int) -> list[str]:
    """
    Suggest completions for the debugger’s `undisplay` command using the current input line and cursor range.
    """
    ...

  def complete_unalias(self, text: str, line: str, begidx: int, endidx: int) -> list[str]:
    """
    Suggest completions for the debugger’s `unalias` command using the current input line and cursor range.
    """
    ...

  complete_commands: _complete_bpnumber
  """
  Declared as `complete_commands = _complete_bpnumber`.
  """

  complete_break: _complete_location
  """
  Declared as `complete_break = _complete_location`.
  """

  complete_b: _complete_location
  """
  Declared as `complete_b = _complete_location`.
  """

  complete_tbreak: _complete_location
  """
  Declared as `complete_tbreak = _complete_location`.
  """

  complete_enable: _complete_bpnumber
  """
  Declared as `complete_enable = _complete_bpnumber`.
  """

  complete_disable: _complete_bpnumber
  """
  Declared as `complete_disable = _complete_bpnumber`.
  """

  complete_condition: _complete_bpnumber
  """
  Declared as `complete_condition = _complete_bpnumber`.
  """

  complete_ignore: _complete_bpnumber
  """
  Declared as `complete_ignore = _complete_bpnumber`.
  """

  complete_clear: _complete_location
  """
  Declared as `complete_clear = _complete_location`.
  """

  complete_cl: _complete_location
  """
  Declared as `complete_cl = _complete_location`.
  """

  complete_debug: _complete_expression
  """
  Declared as `complete_debug = _complete_expression`.
  """

  complete_print: _complete_expression
  """
  Declared as `complete_print = _complete_expression`.
  """

  complete_p: _complete_expression
  """
  Declared as `complete_p = _complete_expression`.
  """

  complete_pp: _complete_expression
  """
  Declared as `complete_pp = _complete_expression`.
  """

  complete_source: _complete_expression
  """
  Declared as `complete_source = _complete_expression`.
  """

  complete_whatis: _complete_expression
  """
  Declared as `complete_whatis = _complete_expression`.
  """

  complete_display: _complete_expression
  """
  Declared as `complete_display = _complete_expression`.
  """

def find_function(funcname: str, filename: str) -> tuple[str, str, int] | None:
  """
  Locate function for `pdb`.
  """
  ...

def main() -> None:
  """
  Entry point for the `pdb` command-line interface.
  """
  ...

def help() -> None:
  """
  Help using `pdb`. Use `pdb.help` from `pdb`.
  """
  ...

def lasti2lineno(code: CodeType, lasti: int) -> int:
  """
  Resolve a bytecode instruction offset to its corresponding source line for debugger display.
  """
  ...
