"""
Configuration functions for the logging package for Python. The core package is based on PEP 282 and comments thereto in comp.lang.python, and influenced by Apache's log4j system.
"""

DEFAULT_LOGGING_CONFIG_PORT: int
"""
Declared as `DEFAULT_LOGGING_CONFIG_PORT = 9030`. Use the symbolic name because values can differ between platforms or releases.
"""

RESET_ERROR: int
"""
Reference `logging.config.RESET_ERROR` by name instead of assuming a particular numeric value. Check availability with `hasattr(logging.config, 'RESET_ERROR')` on other platforms.
"""

IDENTIFIER: Pattern[str]
"""
Reference `logging.config.IDENTIFIER` by name instead of assuming a particular numeric value. Check availability with `hasattr(logging.config, 'IDENTIFIER')` on other platforms.
"""

def dictConfig(config: _DictConfigArgs | dict[str, Any]) -> None:
  """
  Configure logging using a dictionary.
  """
  ...

def fileConfig(fname: StrOrBytesPath | IO[str] | RawConfigParser, defaults: Mapping[str, str] | None=None, disable_existing_loggers: bool=True, encoding: str | None=None) -> None:
  """
  Read the logging configuration from a ConfigParser-format file.
  """
  ...

def valid_ident(s: str) -> Literal[True]:
  """
  Valid ident for `config`. For a `config` instance, call `obj.valid_ident(s)`.
  """
  ...

def listen(port: int=9030, verify: Callable[[bytes], bytes | None] | None=None) -> Thread:
  """
  Start up a socket server on the specified port, and listen for new configurations.
  """
  ...

def stopListening() -> None:
  """
  Stop the listening server which was created with a call to listen().
  """
  ...

class ConvertingMixin:
  """
  For ConvertingXXX's, this mixin class provides common functions
  """

  def convert_with_key(self, key: Any, value: Any, replace: bool=True) -> Any:
    """
    Convert with key for `ConvertingMixin`.
    """
    ...

  def convert(self, value: Any) -> Any:
    """
    Convert for `ConvertingMixin`. For a `ConvertingMixin` instance, call `obj.convert(value)`.
    """
    ...

class ConvertingDict(ConvertingMixin):
  """
  A converting dictionary wrapper.
  """

  def get(self, key: Hashable, default: Any=None) -> Any:
    """
    Return the value for key if key is in the dictionary, else default.
    """
    ...

  def pop(self, key: Hashable, default: Any=None) -> Any:
    """
    D.pop(k[,d]) -> v, remove specified key and return the corresponding value.
    """
    ...

class ConvertingList(ConvertingMixin):
  """
  A converting list wrapper.
  """

  def pop(self, idx: SupportsIndex=-1) -> Any:
    """
    Remove and return item at index (default last).
    """
    ...

class ConvertingTuple(ConvertingMixin):
  """
  A converting tuple wrapper.
  """

class ConvertingTuple(ConvertingMixin):
  """
  A converting tuple wrapper.
  """

class BaseConfigurator:
  """
  The configurator base class which defines some useful defaults.
  """

  CONVERT_PATTERN: Pattern[str]
  """
  Read `value.CONVERT_PATTERN` on a `BaseConfigurator` instance. The annotated type is `Pattern[str]`.
  """

  WORD_PATTERN: Pattern[str]
  """
  Read `value.WORD_PATTERN` on a `BaseConfigurator` instance. The annotated type is `Pattern[str]`.
  """

  DOT_PATTERN: Pattern[str]
  """
  Read `value.DOT_PATTERN` on a `BaseConfigurator` instance. The annotated type is `Pattern[str]`.
  """

  INDEX_PATTERN: Pattern[str]
  """
  Read `value.INDEX_PATTERN` on a `BaseConfigurator` instance. The annotated type is `Pattern[str]`.
  """

  DIGIT_PATTERN: Pattern[str]
  """
  Read `value.DIGIT_PATTERN` on a `BaseConfigurator` instance. The annotated type is `Pattern[str]`.
  """

  value_converters: dict[str, str]
  """
  Read `value.value_converters` on a `BaseConfigurator` instance. The annotated type is `dict[str, str]`.
  """

  importer: Callable[..., Any]
  """
  Read `value.importer` on a `BaseConfigurator` instance. The annotated type is `Callable[..., Any]`.
  """

  config: dict[str, Any]
  """
  Read `value.config` on a `BaseConfigurator` instance. The annotated type is `dict[str, Any]`.
  """

  def resolve(self, s: str) -> Any:
    """
    Resolve strings to objects using standard import and attribute syntax.
    """
    ...

  def ext_convert(self, value: str) -> Any:
    """
    Default converter for the ext:// protocol.
    """
    ...

  def cfg_convert(self, value: str) -> Any:
    """
    Default converter for the cfg:// protocol.
    """
    ...

  def convert(self, value: Any) -> Any:
    """
    Convert values to an appropriate type. dicts, lists and tuples are replaced by their converting alternatives. Strings are checked to see if they have a conversion format and are converted if they do.
    """
    ...

  def configure_custom(self, config: dict[str, Any]) -> Any:
    """
    Configure an object with a user-supplied factory.
    """
    ...

  def as_tuple(self, value: list[Any] | tuple[Any, ...]) -> tuple[Any, ...]:
    """
    Utility function which converts lists to tuples.
    """
    ...

class DictConfigurator(BaseConfigurator):
  """
  Configure logging using a dictionary-like object to describe the configuration.
  """

  def configure(self) -> None:
    """
    Do the configuration.
    """
    ...

  def configure_formatter(self, config: _FormatterConfiguration) -> Formatter | Any:
    """
    Configure a formatter from a dictionary.
    """
    ...

  def configure_filter(self, config: _FilterConfiguration) -> Filter | Any:
    """
    Configure a filter from a dictionary.
    """
    ...

  def add_filters(self, filterer: Filterer, filters: Iterable[_FilterType]) -> None:
    """
    Add filters to a filterer from a list of names.
    """
    ...

  def configure_handler(self, config: _HandlerConfiguration) -> Handler | Any:
    """
    Configure a handler from a dictionary.
    """
    ...

  def add_handlers(self, logger: Logger, handlers: Iterable[str]) -> None:
    """
    Add handlers to a logger from a list of names.
    """
    ...

  def common_logger_config(self, logger: Logger, config: _LoggerConfiguration, incremental: bool=False) -> None:
    """
    Perform configuration which is common to root and non-root loggers.
    """
    ...

  def configure_logger(self, name: str, config: _LoggerConfiguration, incremental: bool=False) -> None:
    """
    Configure a non-root logger from a dictionary.
    """
    ...

  def configure_root(self, config: _LoggerConfiguration, incremental: bool=False) -> None:
    """
    Configure a root logger from a dictionary.
    """
    ...

dictConfigClass: DictConfigurator
"""
Declared as `dictConfigClass = DictConfigurator`.
"""
