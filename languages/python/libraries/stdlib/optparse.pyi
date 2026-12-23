"""
A powerful, extensible, and easy-to-use option parser.
"""

NO_DEFAULT: Any
"""
Declared as `NO_DEFAULT = ('NO', 'DEFAULT')`. Use the symbolic name because values can differ between platforms or releases.
"""

SUPPRESS_HELP: str
"""
Declared as `SUPPRESS_HELP = 'SUPPRESSHELP'`. Use the symbolic name because values can differ between platforms or releases.
"""

SUPPRESS_USAGE: str
"""
Declared as `SUPPRESS_USAGE = 'SUPPRESSUSAGE'`. Use the symbolic name because values can differ between platforms or releases.
"""

def check_builtin(option: Option, opt: str, value: str) -> complex:
  """
  Validate builtin for `optparse`.
  """
  ...

def check_choice(option: Option, opt: str, value: str) -> str:
  """
  Validate choice for `optparse`.
  """
  ...

class OptParseError(Exception):
  """
  Reports opt parse error conditions in `optparse`. Catch it as `Exception` to handle related failures together.
  """

  msg: str
  """
  Read `value.msg` on a `OptParseError` instance. The annotated type is `str`.
  """

class BadOptionError(OptParseError):
  """
  Raised if an invalid option is seen on the command line.
  """

  opt_str: str
  """
  Read `value.opt_str` on a `BadOptionError` instance. The annotated type is `str`.
  """

class AmbiguousOptionError(BadOptionError):
  """
  Raised if an ambiguous option is seen on the command line.
  """

  possibilities: Iterable[str]
  """
  Read `value.possibilities` on a `AmbiguousOptionError` instance. The annotated type is `Iterable[str]`.
  """

class OptionError(OptParseError):
  """
  Raised if an Option instance is created with invalid or inconsistent arguments.
  """

  option_id: str
  """
  Read `value.option_id` on a `OptionError` instance. The annotated type is `str`.
  """

class OptionConflictError(OptionError):
  """
  Raised if conflicting options are added to an OptionParser.
  """

class OptionValueError(OptParseError):
  """
  Raised if an invalid option value is encountered on the command line.
  """

class HelpFormatter:
  """
  Abstract base class for formatting option help. OptionParser instances should use one of the HelpFormatter subclasses for formatting help; by default IndentedHelpFormatter is used.
  """

  NO_DEFAULT_VALUE: str
  """
  Read `value.NO_DEFAULT_VALUE` on a `HelpFormatter` instance. The annotated type is `str`.
  """

  current_indent: int
  """
  Read `value.current_indent` on a `HelpFormatter` instance. The annotated type is `int`.
  """

  default_tag: str
  """
  Read `value.default_tag` on a `HelpFormatter` instance. The annotated type is `str`.
  """

  help_position: int
  """
  Read `value.help_position` on a `HelpFormatter` instance. The annotated type is `int`.
  """

  help_width: int | MaybeNone
  """
  Read `value.help_width` on a `HelpFormatter` instance. Handle `None` before using the value.
  """

  indent_increment: int
  """
  Read `value.indent_increment` on a `HelpFormatter` instance. The annotated type is `int`.
  """

  level: int
  """
  Read `value.level` on a `HelpFormatter` instance. The annotated type is `int`.
  """

  max_help_position: int
  """
  Read `value.max_help_position` on a `HelpFormatter` instance. The annotated type is `int`.
  """

  option_strings: dict[Option, str]
  """
  Read `value.option_strings` on a `HelpFormatter` instance. The annotated type is `dict[Option, str]`.
  """

  parser: OptionParser
  """
  Read `value.parser` on a `HelpFormatter` instance. The annotated type is `OptionParser`.
  """

  short_first: bool | Literal[0, 1]
  """
  Read `value.short_first` on a `HelpFormatter` instance. The annotated type is `bool | Literal[0, 1]`.
  """

  width: int
  """
  Read `value.width` on a `HelpFormatter` instance. The annotated type is `int`.
  """

  def dedent(self) -> None:
    """
    Dedent using `HelpFormatter`. Use `optparse.HelpFormatter.dedent` from `optparse`.
    """
    ...

  def expand_default(self, option: Option) -> str:
    """
    Expand default for `HelpFormatter`. For a `HelpFormatter` instance, call `obj.expand_default(option)`.
    """
    ...

  def format_description(self, description: str | None) -> str:
    """
    Format description for `HelpFormatter`.
    """
    ...

  def format_epilog(self, epilog: str | None) -> str:
    """
    Format epilog for `HelpFormatter`.
    """
    ...

  def format_heading(self, heading: str) -> str:
    """
    Format heading for `HelpFormatter`.
    """
    ...

  def format_option(self, option: Option) -> str:
    """
    Format option for `HelpFormatter`.
    """
    ...

  def format_option_strings(self, option: Option) -> str:
    """
    Return a comma-separated list of option strings & metavariables.
    """
    ...

  def format_usage(self, usage: str) -> str:
    """
    Format usage for `HelpFormatter`.
    """
    ...

  def indent(self) -> None:
    """
    Indent using `HelpFormatter`. Use `optparse.HelpFormatter.indent` from `optparse`.
    """
    ...

  def set_long_opt_delimiter(self, delim: str) -> None:
    """
    Set long opt delimiter for `HelpFormatter`.
    """
    ...

  def set_parser(self, parser: OptionParser) -> None:
    """
    Set parser for `HelpFormatter`.
    """
    ...

  def set_short_opt_delimiter(self, delim: str) -> None:
    """
    Set short opt delimiter for `HelpFormatter`.
    """
    ...

  def store_option_strings(self, parser: OptionParser) -> None:
    """
    Store option strings for `HelpFormatter`. For a `HelpFormatter` instance, call `obj.store_option_strings(parser)`.
    """
    ...

class IndentedHelpFormatter(HelpFormatter):
  """
  Format help with indented section bodies.
  """

  def format_heading(self, heading: str) -> str:
    """
    Returns `'%*s%s:\\n' % (self.current_indent, '', heading)`.
    """
    ...

  def format_usage(self, usage: str) -> str:
    """
    Returns `_('Usage: %s\\n') % usage`.
    """
    ...

class TitledHelpFormatter(HelpFormatter):
  """
  Format help with underlined section headers.
  """

  def format_heading(self, heading: str) -> str:
    """
    Returns `'%s\\n%s\\n' % (heading, '=-'[self.level] * len(heading))`.
    """
    ...

  def format_usage(self, usage: str) -> str:
    """
    Returns `'%s %s\\n' % (self.format_heading(_('Usage')), usage)`.
    """
    ...

class Option:
  """
  Instance attributes: _short_opts : [string] _long_opts : [string]
  """

  ACTIONS: tuple[str, ...]
  """
  All actions must be listed in ACTIONS.
  """

  ALWAYS_TYPED_ACTIONS: tuple[str, ...]
  """
  Actions that always take a type (i.e. whose options always take a value) are additionally listed here.  The only effect of this is that `!optparse` assigns the default type, `"string"`, to options with no explicit type whose action is listed in `ALWAYS_TYPED_ACTIONS`.
  """

  ATTRS: list[str]
  """
  Read `value.ATTRS` on a `Option` instance. The annotated type is `list[str]`.
  """

  CHECK_METHODS: list[Callable[[Self], object]] | None
  """
  Read `value.CHECK_METHODS` on a `Option` instance. Handle `None` before using the value.
  """

  CONST_ACTIONS: tuple[str, ...]
  """
  Read `value.CONST_ACTIONS` on a `Option` instance. The annotated type is `tuple[str, ...]`.
  """

  STORE_ACTIONS: tuple[str, ...]
  """
  "store" actions are additionally listed here.
  """

  TYPED_ACTIONS: tuple[str, ...]
  """
  "typed" actions are additionally listed here.
  """

  TYPES: tuple[str, ...]
  """
  A tuple of type names; in your subclass, simply define a new tuple
  """

  TYPE_CHECKER: dict[str, Callable[[Option, str, str], object]]
  """
  Read `value.TYPE_CHECKER` on a `Option` instance. The annotated type is `dict[str, Callable[[Option, str, str], object]]`.
  """

  action: str
  """
  (default: `"store"`)
  """

  type: str | None
  """
  (default: `"string"`)
  """

  dest: str | None
  """
  (default: derived from option strings)
  """

  default: Any
  """
  The value to use for this option's destination if the option is not seen on the command line.  See also `OptionParser.set_defaults`.
  """

  nargs: int
  """
  Read `value.nargs` on a `Option` instance. The annotated type is `int`.
  """

  const: Any | None
  """
  For actions that store a constant value, the constant value to store.
  """

  choices: list[str] | tuple[str, ...] | None
  """
  For options of type `"choice"`, the list of strings the user may choose from.
  """

  callback: Callable[..., object] | None
  """
  For options with action `"callback"`, the callable to call when this option is seen.  See section `optparse-option-callbacks` for detail on the arguments passed to the callable.
  """

  callback_args: tuple[Any, ...] | None
  """
  Additional positional and keyword arguments to pass to `callback` after the four standard callback arguments.
  """

  callback_kwargs: dict[str, Any] | None
  """
  Read `value.callback_kwargs` on a `Option` instance. Handle `None` before using the value.
  """

  help: str | None
  """
  Help text to print for this option when listing all available options after the user supplies a `Option.help` option (such as `--help`).  If no help text is supplied, the option will be listed without help text.  To hide this option, use the special value `optparse.SUPPRESS_HELP`.
  """

  metavar: str | None
  """
  (default: derived from option strings)
  """

  def check_value(self, opt: str, value: str) -> Any:
    """
    Validate value for `Option`.
    """
    ...

  def convert_value(self, opt: str, value: str | tuple[str, ...] | None) -> Any:
    """
    Convert value for `Option`.
    """
    ...

  def get_opt_string(self) -> str:
    """
    Read opt string from `Option`.
    """
    ...

  def process(self, opt: str, value: str | tuple[str, ...] | None, values: Values, parser: OptionParser) -> int:
    """
    Process using `Option`. The result is returned as `int`.
    """
    ...

  def take_action(self, action: str, dest: str, opt: str, value: Any, values: Values, parser: OptionParser) -> int:
    """
    Take action using `Option`. The result is returned as `int`.
    """
    ...

  def takes_value(self) -> bool:
    """
    Returns `self.type is not None`.
    """
    ...

make_option: Option
"""
Declared as `make_option = Option`.
"""

class OptionContainer:
  """
  Abstract base class.
  """

  conflict_handler: str
  """
  Read `value.conflict_handler` on a `OptionContainer` instance. The annotated type is `str`.
  """

  defaults: dict[str, Any]
  """
  Read `value.defaults` on a `OptionContainer` instance. The annotated type is `dict[str, Any]`.
  """

  description: str | None
  """
  Read `value.description` on a `OptionContainer` instance. Handle `None` before using the value.
  """

  option_class: type[Option]
  """
  Read `value.option_class` on a `OptionContainer` instance. The annotated type is `type[Option]`.
  """

  def add_option(self, opt: Option, /) -> Option:
    """
    To define an option with only a short option string.
    """
    ...

  def add_option(self, opt_str: str, /, *opts: str | None, action: str | None=None, type: str | builtins.type | None=None, dest: str | None=None, default: Any=..., nargs: int | None=None, const: Any | None=None, choices: list[str] | tuple[str, ...] | None=None, callback: Callable[..., object] | None=None, callback_args: tuple[Any, ...] | None=None, callback_kwargs: dict[str, Any] | None=None, help: str | None=None, metavar: str | None=None, **kwargs: Any) -> Option:
    """
    To define an option with only a short option string.
    """
    ...

  def add_options(self, option_list: Iterable[Option]) -> None:
    """
    Register options for `OptionContainer`.
    """
    ...

  def destroy(self) -> None:
    """
    see OptionParser.destroy().
    """
    ...

  def format_option_help(self, formatter: HelpFormatter) -> str:
    """
    Format option help for `OptionContainer`.
    """
    ...

  def format_description(self, formatter: HelpFormatter) -> str:
    """
    Returns `formatter.format_description(self.get_description())`.
    """
    ...

  def format_help(self, formatter: HelpFormatter) -> str:
    """
    Format help for `OptionContainer`.
    """
    ...

  def get_description(self) -> str | None:
    """
    Returns `self.description`.
    """
    ...

  def get_option(self, opt_str: str) -> Option | None:
    """
    Returns the Option instance with the option string *opt_str*, or `None` if no options have that option string.
    """
    ...

  def has_option(self, opt_str: str) -> bool:
    """
    Return `True` if the OptionParser has an option with option string *opt_str* (e.g., `-q` or `--verbose`).
    """
    ...

  def remove_option(self, opt_str: str) -> None:
    """
    If the `OptionParser` has an option corresponding to *opt_str*, that option is removed. If that option provided any other option strings, all of those option strings become invalid. If *opt_str* does not occur in any option belonging to this `OptionParser`, raises `ValueError`.
    """
    ...

  def set_conflict_handler(self, handler: Literal['error', 'resolve']) -> None:
    """
    Set conflict handler for `OptionContainer`.
    """
    ...

  def set_description(self, description: str | None) -> None:
    """
    Set description for `OptionContainer`.
    """
    ...

class OptionGroup(OptionContainer):
  """
  Extends `OptionContainer` for option group. Pass to `optparse.OptionParser.add_option_group()`.
  """

  option_list: list[Option]
  """
  Read `value.option_list` on a `OptionGroup` instance. The annotated type is `list[Option]`.
  """

  parser: OptionParser
  """
  Read `value.parser` on a `OptionGroup` instance. The annotated type is `OptionParser`.
  """

  title: str
  """
  Read `value.title` on a `OptionGroup` instance. The annotated type is `str`.
  """

  def set_title(self, title: str) -> None:
    """
    Set title for `OptionGroup`.
    """
    ...

class Values:
  """
  An object holding parsed argument names and values as attributes. Normally created by calling when calling `OptionParser.parse_args`, and can be overridden by a custom subclass passed to the *values* argument of
  """

  def ensure_value(self, attr: str, value: object) -> Any:
    """
    Ensure value for `Values`. For a `Values` instance, call `obj.ensure_value(attr, value)`.
    """
    ...

  def read_file(self, filename: str, mode: Literal['careful', 'loose']='careful') -> None:
    """
    Read file from `Values`.
    """
    ...

  def read_module(self, modname: str, mode: Literal['careful', 'loose']='careful') -> None:
    """
    Read module from `Values`.
    """
    ...

class OptionParser(OptionContainer):
  """
  Class attributes: standard_option_list : [Option] list of standard options that will be accepted by all instances of this parser class (intended to be overridden by subclasses).
  """

  allow_interspersed_args: bool
  """
  Read `value.allow_interspersed_args` on a `OptionParser` instance. The annotated type is `bool`.
  """

  epilog: str | None
  """
  Read `value.epilog` on a `OptionParser` instance. Handle `None` before using the value.
  """

  formatter: HelpFormatter
  """
  Read `value.formatter` on a `OptionParser` instance. The annotated type is `HelpFormatter`.
  """

  largs: list[str] | None
  """
  Read `value.largs` on a `OptionParser` instance. Handle `None` before using the value.
  """

  option_groups: list[OptionGroup]
  """
  Read `value.option_groups` on a `OptionParser` instance. The annotated type is `list[OptionGroup]`.
  """

  option_list: list[Option]
  """
  Read `value.option_list` on a `OptionParser` instance. The annotated type is `list[Option]`.
  """

  process_default_values: bool
  """
  Read `value.process_default_values` on a `OptionParser` instance. The annotated type is `bool`.
  """

  prog: str | None
  """
  Read `value.prog` on a `OptionParser` instance. Handle `None` before using the value.
  """

  rargs: list[str] | None
  """
  Read `value.rargs` on a `OptionParser` instance. Handle `None` before using the value.
  """

  standard_option_list: list[Option]
  """
  Read `value.standard_option_list` on a `OptionParser` instance. The annotated type is `list[Option]`.
  """

  usage: str | None
  """
  Read `value.usage` on a `OptionParser` instance. Handle `None` before using the value.
  """

  values: Values | None
  """
  Read `value.values` on a `OptionParser` instance. Handle `None` before using the value.
  """

  version: str
  """
  Read `value.version` on a `OptionParser` instance. The annotated type is `str`.
  """

  def add_option_group(self, opt_group: OptionGroup, /) -> OptionGroup:
    """
    Register option group for `OptionParser`.
    """
    ...

  def add_option_group(self, title: str, /, description: str | None=None) -> OptionGroup:
    """
    Register option group for `OptionParser`.
    """
    ...

  def check_values(self, values: Values, args: list[str]) -> tuple[Values, list[str]]:
    """
    Check that the supplied option values and leftover arguments are valid. Returns the option values and leftover arguments (possibly adjusted, possibly completely new -- whatever you like). Default implementation just returns the passed-in values; subclasses may override as desired.
    """
    ...

  def disable_interspersed_args(self) -> None:
    """
    Set parsing to stop on the first non-option. Use this if you have a command processor which runs another command that has options of its own and you want to make sure these options don't get confused.
    """
    ...

  def enable_interspersed_args(self) -> None:
    """
    Set parsing to not stop on the first non-option, allowing interspersing switches with command arguments. This is the default behavior. See also disable_interspersed_args() and the class documentation description of the attribute allow_interspersed_args.
    """
    ...

  def error(self, msg: str) -> NoReturn:
    """
    Print a usage message incorporating 'msg' to stderr and exit. If you override this in a subclass, it should not return -- it should either exit or raise an exception.
    """
    ...

  def exit(self, status: int=0, msg: str | None=None) -> NoReturn:
    """
    Exit for `OptionParser`. For a `OptionParser` instance, call `obj.exit(status, msg)`.
    """
    ...

  def expand_prog_name(self, s: str) -> str:
    """
    Returns `s.replace('%prog', self.get_prog_name())`.
    """
    ...

  def format_epilog(self, formatter: HelpFormatter) -> str:
    """
    Returns `formatter.format_epilog(self.epilog)`.
    """
    ...

  def format_help(self, formatter: HelpFormatter | None=None) -> str:
    """
    Format help for `OptionParser`.
    """
    ...

  def format_option_help(self, formatter: HelpFormatter | None=None) -> str:
    """
    Format option help for `OptionParser`.
    """
    ...

  def get_default_values(self) -> Values:
    """
    Read default values from `OptionParser`.
    """
    ...

  def get_option_group(self, opt_str: str) -> OptionGroup | None:
    """
    Return the `OptionGroup` to which the short or long option string *opt_str* (e.g. `'-o'` or `'--option'`) belongs. If there's no such `OptionGroup`, return `None`.
    """
    ...

  def get_prog_name(self) -> str:
    """
    Read prog name from `OptionParser`.
    """
    ...

  def get_usage(self) -> str:
    """
    Same as `print_usage` but returns the usage string instead of printing it.
    """
    ...

  def get_version(self) -> str:
    """
    Same as `print_version` but returns the version string instead of printing it.
    """
    ...

  def parse_args(self, args: list[str] | None=None, values: Values | None=None) -> tuple[Values, list[str]]:
    """
    Parse the command-line options found in 'args' (default: sys.argv[1:]). Any errors result in a call to 'error()', which by default prints the usage message to stderr and calls sys.exit() with an error message. On success returns a pair (values, args) where 'values' is a Values instance (with all your option values) and 'args' is the list of arguments left over after parsing options.
    """
    ...

  def print_usage(self, file: SupportsWrite[str] | None=None) -> None:
    """
    Print the usage message for the current program (self.usage) to 'file' (default stdout). Any occurrence of the string "%prog" in self.usage is replaced with the name of the current program (basename of sys.argv[0]). Does nothing if self.usage is empty or not defined.
    """
    ...

  def print_help(self, file: SupportsWrite[str] | None=None) -> None:
    """
    Print an extended help message, listing all options and any help text provided with them, to 'file' (default stdout).
    """
    ...

  def print_version(self, file: SupportsWrite[str] | None=None) -> None:
    """
    Print the version message for this program (self.version) to 'file' (default stdout). As with print_usage(), any occurrence of "%prog" in self.version is replaced by the current program's name. Does nothing if self.version is empty or undefined.
    """
    ...

  def set_default(self, dest: str, value: Any) -> None:
    """
    Set default for `OptionParser`.
    """
    ...

  def set_defaults(self, **kwargs: Any) -> None:
    """
    Set default values for several option destinations at once.  Using
    """
    ...

  def set_process_default_values(self, process: bool) -> None:
    """
    Set process default values for `OptionParser`.
    """
    ...

  def set_usage(self, usage: str | None) -> None:
    """
    Set the usage string according to the rules described above for the `usage` constructor keyword argument.  Passing `None` sets the default usage string; use `optparse.SUPPRESS_USAGE` to suppress a usage message.
    """
    ...
