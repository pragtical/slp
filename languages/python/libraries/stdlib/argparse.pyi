"""
Command-line parsing library
"""

ONE_OR_MORE: str
"""
Declared as `ONE_OR_MORE = '+'`. Use the symbolic name because values can differ between platforms or releases.
"""

OPTIONAL: str
"""
Declared as `OPTIONAL = '?'`. Use the symbolic name because values can differ between platforms or releases.
"""

PARSER: str
"""
Declared as `PARSER = 'A...'`. Use the symbolic name because values can differ between platforms or releases.
"""

REMAINDER: str
"""
Declared as `REMAINDER = '...'`. Use the symbolic name because values can differ between platforms or releases.
"""

SUPPRESS: str
"""
Declared as `SUPPRESS = '==SUPPRESS=='`. Use the symbolic name because values can differ between platforms or releases.
"""

ZERO_OR_MORE: str
"""
Declared as `ZERO_OR_MORE = '*'`. Use the symbolic name because values can differ between platforms or releases.
"""

class ArgumentError(Exception):
  """
  An error from creating or using an argument (optional or positional).
  """

  argument_name: str | None
  """
  Read `value.argument_name` on a `ArgumentError` instance. Handle `None` before using the value.
  """

  message: str
  """
  Read `value.message` on a `ArgumentError` instance. The annotated type is `str`.
  """

class ArgumentParser:
  """
  Object for parsing command line strings into Python objects.
  """

  prog: str
  """
  Read `value.prog` on a `ArgumentParser` instance. The annotated type is `str`.
  """

  usage: str | None
  """
  Read `value.usage` on a `ArgumentParser` instance. Handle `None` before using the value.
  """

  epilog: str | None
  """
  Read `value.epilog` on a `ArgumentParser` instance. Handle `None` before using the value.
  """

  formatter_class: _FormatterClass
  """
  Read `value.formatter_class` on a `ArgumentParser` instance. The annotated type is `_FormatterClass`.
  """

  fromfile_prefix_chars: str | None
  """
  Read `value.fromfile_prefix_chars` on a `ArgumentParser` instance. Handle `None` before using the value.
  """

  add_help: bool
  """
  Read `value.add_help` on a `ArgumentParser` instance. The annotated type is `bool`.
  """

  allow_abbrev: bool
  """
  Read `value.allow_abbrev` on a `ArgumentParser` instance. The annotated type is `bool`.
  """

  exit_on_error: bool
  """
  Read `value.exit_on_error` on a `ArgumentParser` instance. The annotated type is `bool`.
  """

  suggest_on_error: bool
  """
  Read `value.suggest_on_error` on a `ArgumentParser` instance. The annotated type is `bool`.
  """

  color: bool
  """
  Read `value.color` on a `ArgumentParser` instance. The annotated type is `bool`.
  """

  def parse_args(self, args: Iterable[str] | None=None, namespace: None=None) -> Namespace:
    """
    Convert argument strings to objects and assign them as attributes of the namespace.  Return the populated namespace.
    """
    ...

  def parse_args(self, args: Iterable[str] | None, namespace: _N) -> _N:
    """
    Convert argument strings to objects and assign them as attributes of the namespace.  Return the populated namespace.
    """
    ...

  def parse_args(self, *, namespace: _N) -> _N:
    """
    Convert argument strings to objects and assign them as attributes of the namespace.  Return the populated namespace.
    """
    ...

  def add_subparsers(self, *, title: str='subcommands', description: str | None=None, prog: str | None=None, action: type[Action]=..., option_string: str=..., dest: str | None=None, required: bool=False, help: str | None=None, metavar: str | None=None) -> _SubParsersAction[_ArgumentParserT]:
    """
    Many programs split up their functionality into a number of subcommands, for example, the `svn` program can invoke subcommands like `svn checkout`, `svn update`, and `svn commit`.  Splitting up functionality this way can be a particularly good idea when a program performs several different functions which require different kinds of command-line arguments.
    """
    ...

  def add_subparsers(self, *, title: str='subcommands', description: str | None=None, prog: str | None=None, parser_class: type[_ArgumentParserT], action: type[Action]=..., option_string: str=..., dest: str | None=None, required: bool=False, help: str | None=None, metavar: str | None=None) -> _SubParsersAction[_ArgumentParserT]:
    """
    Many programs split up their functionality into a number of subcommands, for example, the `svn` program can invoke subcommands like `svn checkout`, `svn update`, and `svn commit`.  Splitting up functionality this way can be a particularly good idea when a program performs several different functions which require different kinds of command-line arguments.
    """
    ...

  def print_usage(self, file: SupportsWrite[str] | None=None) -> None:
    """
    Print a brief description of how the `ArgumentParser` should be invoked on the command line.  If *file* is `None`, `sys.stdout` is assumed.
    """
    ...

  def print_help(self, file: SupportsWrite[str] | None=None) -> None:
    """
    Print a help message, including the program usage and information about the arguments registered with the `ArgumentParser`.  If *file* is `None`, `sys.stdout` is assumed.
    """
    ...

  def format_usage(self, formatter: HelpFormatter | None=None) -> str:
    """
    Return a string containing a brief description of how the
    """
    ...

  def format_help(self, formatter: HelpFormatter | None=None) -> str:
    """
    Return a string containing a help message, including the program usage and information about the arguments registered with the `ArgumentParser`.
    """
    ...

  def format_usage(self) -> str:
    """
    Return a string containing a brief description of how the
    """
    ...

  def format_help(self) -> str:
    """
    Return a string containing a help message, including the program usage and information about the arguments registered with the `ArgumentParser`.
    """
    ...

  def parse_known_args(self, args: Iterable[str] | None=None, namespace: None=None) -> tuple[Namespace, list[str]]:
    """
    Sometimes a script only needs to handle a specific set of command-line arguments, leaving any unrecognized arguments for another script or program. In these cases, the `ArgumentParser.parse_known_args` method can be useful.
    """
    ...

  def parse_known_args(self, args: Iterable[str] | None, namespace: _N) -> tuple[_N, list[str]]:
    """
    Sometimes a script only needs to handle a specific set of command-line arguments, leaving any unrecognized arguments for another script or program. In these cases, the `ArgumentParser.parse_known_args` method can be useful.
    """
    ...

  def parse_known_args(self, *, namespace: _N) -> tuple[_N, list[str]]:
    """
    Sometimes a script only needs to handle a specific set of command-line arguments, leaving any unrecognized arguments for another script or program. In these cases, the `ArgumentParser.parse_known_args` method can be useful.
    """
    ...

  def convert_arg_line_to_args(self, arg_line: str) -> list[str]:
    """
    Arguments that are read from a file (see the *fromfile_prefix_chars* keyword argument to the `ArgumentParser` constructor) are read one argument per line. `convert_arg_line_to_args` can be overridden for fancier reading.
    """
    ...

  def exit(self, status: int=0, message: str | None=None) -> NoReturn:
    """
    This method terminates the program, exiting with the specified *status* and, if given, it prints a *message* to `sys.stderr` before that. The user can override this method to handle these steps differently.
    """
    ...

  def error(self, message: str) -> NoReturn:
    """
    Prints a usage message incorporating the message to stderr and exits.
    """
    ...

  def parse_intermixed_args(self, args: Iterable[str] | None=None, namespace: None=None) -> Namespace:
    """
    Parse intermixed args for `ArgumentParser`.
    """
    ...

  def parse_intermixed_args(self, args: Iterable[str] | None, namespace: _N) -> _N:
    """
    Parse intermixed args for `ArgumentParser`.
    """
    ...

  def parse_intermixed_args(self, *, namespace: _N) -> _N:
    """
    Parse intermixed args for `ArgumentParser`.
    """
    ...

  def parse_known_intermixed_args(self, args: Iterable[str] | None=None, namespace: None=None) -> tuple[Namespace, list[str]]:
    """
    A number of Unix commands allow the user to intermix optional arguments with positional arguments.  The `ArgumentParser.parse_intermixed_args` and `ArgumentParser.parse_known_intermixed_args` methods support this parsing style.
    """
    ...

  def parse_known_intermixed_args(self, args: Iterable[str] | None, namespace: _N) -> tuple[_N, list[str]]:
    """
    A number of Unix commands allow the user to intermix optional arguments with positional arguments.  The `ArgumentParser.parse_intermixed_args` and `ArgumentParser.parse_known_intermixed_args` methods support this parsing style.
    """
    ...

  def parse_known_intermixed_args(self, *, namespace: _N) -> tuple[_N, list[str]]:
    """
    A number of Unix commands allow the user to intermix optional arguments with positional arguments.  The `ArgumentParser.parse_intermixed_args` and `ArgumentParser.parse_known_intermixed_args` methods support this parsing style.
    """
    ...

  description: str | None
  """
  Read `value.description` on a `ArgumentParser` instance. Handle `None` before using the value.
  """

  prefix_chars: str
  """
  Read `value.prefix_chars` on a `ArgumentParser` instance. The annotated type is `str`.
  """

  argument_default: Any
  """
  Read `value.argument_default` on a `ArgumentParser` instance. The annotated type is `Any`.
  """

  conflict_handler: str
  """
  Read `value.conflict_handler` on a `ArgumentParser` instance. The annotated type is `str`.
  """

  def register(self, registry_name: str, value: Any, object: Any) -> None:
    """
    Sometimes it's desirable to use a custom string in error messages to provide more user-friendly output. In these cases, `!register` can be used to register custom actions or types with a parser and allow you to reference the type by their registered name instead of their callable name.
    """
    ...

  def set_defaults(self, **kwargs: Any) -> None:
    """
    Call `obj.set_defaults()` on a `ArgumentParser` instance. The operation returns no value.
    """
    ...

  def get_default(self, dest: str) -> Any:
    """
    Get the default value for a namespace attribute, as set by either
    """
    ...

  def add_argument(self, *name_or_flags: str, action: str | type[Action]=..., nargs: int | str | None=None, const: Any=..., default: Any=..., type: _ActionType=..., choices: Iterable[Any] | None=..., required: bool=..., help: str | None=..., metavar: str | tuple[str, ...] | None=..., dest: str | None=..., version: str=..., **kwargs: Any) -> Action:
    """
    Call `obj.add_argument(action, nargs, const, default, type, choices, required, help, metavar, dest, version)` on a `ArgumentParser` instance. The annotated result is `Action`.
    """
    ...

  def add_argument_group(self, title: str | None=None, description: str | None=None, *, argument_default: Any=..., conflict_handler: str=...) -> _ArgumentGroup:
    """
    By default, `ArgumentParser` groups command-line arguments into "positional arguments" and "options" when displaying help messages. When there is a better conceptual grouping of arguments than this default one, appropriate groups can be created using the
    """
    ...

  def add_argument_group(self, title: str | None=None, description: str | None=None, *, prefix_chars: str, argument_default: Any=..., conflict_handler: str=...) -> _ArgumentGroup:
    """
    By default, `ArgumentParser` groups command-line arguments into "positional arguments" and "options" when displaying help messages. When there is a better conceptual grouping of arguments than this default one, appropriate groups can be created using the
    """
    ...

  def add_mutually_exclusive_group(self, *, required: bool=False) -> _MutuallyExclusiveGroup:
    """
    Call `obj.add_mutually_exclusive_group(required)` on a `ArgumentParser` instance. The annotated result is `_MutuallyExclusiveGroup`.
    """
    ...

class HelpFormatter:
  """
  Formatter for generating usage messages and argument help strings.
  """

  def start_section(self, heading: str | None) -> None:
    """
    Begin section for `HelpFormatter`.
    """
    ...

  def end_section(self) -> None:
    """
    Finish section for `HelpFormatter`.
    """
    ...

  def add_text(self, text: str | None) -> None:
    """
    Register text for `HelpFormatter`.
    """
    ...

  def add_usage(self, usage: str | None, actions: Iterable[Action], groups: Iterable[_MutuallyExclusiveGroup], prefix: str | None=None) -> None:
    """
    Register usage for `HelpFormatter`.
    """
    ...

  def add_argument(self, action: Action) -> None:
    """
    Register argument for `HelpFormatter`.
    """
    ...

  def add_arguments(self, actions: Iterable[Action]) -> None:
    """
    Register arguments for `HelpFormatter`.
    """
    ...

  def format_help(self) -> str:
    """
    Return a string containing a help message, including the program usage and information about the arguments registered with the `ArgumentParser`.
    """
    ...

class RawDescriptionHelpFormatter(HelpFormatter):
  """
  Help message formatter which retains any formatting in descriptions.
  """

class RawTextHelpFormatter(RawDescriptionHelpFormatter):
  """
  Help message formatter which retains formatting of all help text.
  """

class ArgumentDefaultsHelpFormatter(HelpFormatter):
  """
  Help message formatter which adds default values to argument help.
  """

class MetavarTypeHelpFormatter(HelpFormatter):
  """
  Help message formatter which uses the argument 'type' as the default metavar value (instead of the argument 'dest')
  """

class Action:
  """
  Information about how to convert command line strings to Python objects.
  """

  option_strings: Sequence[str]
  """
  Read `value.option_strings` on a `Action` instance. The annotated type is `Sequence[str]`.
  """

  dest: str
  """
  Read `value.dest` on a `Action` instance. The annotated type is `str`.
  """

  nargs: int | str | None
  """
  Read `value.nargs` on a `Action` instance. Handle `None` before using the value.
  """

  const: Any
  """
  Read `value.const` on a `Action` instance. The annotated type is `Any`.
  """

  default: Any
  """
  Read `value.default` on a `Action` instance. The annotated type is `Any`.
  """

  type: _ActionType | None
  """
  Read `value.type` on a `Action` instance. Handle `None` before using the value.
  """

  choices: Iterable[Any] | None
  """
  Read `value.choices` on a `Action` instance. Handle `None` before using the value.
  """

  required: bool
  """
  Read `value.required` on a `Action` instance. The annotated type is `bool`.
  """

  help: str | None
  """
  Read `value.help` on a `Action` instance. Handle `None` before using the value.
  """

  metavar: str | tuple[str, ...] | None
  """
  Read `value.metavar` on a `Action` instance. Handle `None` before using the value.
  """

  def format_usage(self) -> str:
    """
    Returns `self.option_strings[0]`.
    """
    ...

class BooleanOptionalAction(Action):
  """
  Information about how to convert command line strings to Python objects.
  """

class BooleanOptionalAction(Action):
  """
  Information about how to convert command line strings to Python objects.
  """

class Namespace:
  """
  Simple class used by default by `ArgumentParser.parse_args` to create an object holding attributes and return it.
  """

class FileType:
  """
  Deprecated factory for creating file object types
  """

class ArgumentTypeError(Exception):
  """
  An error from trying to convert a command line string to a type.
  """
