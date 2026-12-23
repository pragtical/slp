"""
Configuration file parser.
"""

UNNAMED_SECTION: _UNNAMED_SECTION
"""
A special object representing a section name used to reference the unnamed section (see `unnamed-sections`).
"""

DEFAULTSECT: str
"""
Declared as `DEFAULTSECT = 'DEFAULT'`. Use the symbolic name because values can differ between platforms or releases.
"""

MAX_INTERPOLATION_DEPTH: int
"""
Declared as `MAX_INTERPOLATION_DEPTH = 10`. Use the symbolic name because values can differ between platforms or releases.
"""

class Interpolation:
  """
  Dummy interpolation that passes the value through with no changes.
  """

  def before_get(self, parser: _Parser, section: _SectionName, option: str, value: str, defaults: _Section) -> str:
    """
    Before get for `Interpolation`. For a `Interpolation` instance, call `obj.before_get(parser, section, option, value, defaults)`.
    """
    ...

  def before_set(self, parser: _Parser, section: _SectionName, option: str, value: str) -> str:
    """
    Before set for `Interpolation`. For a `Interpolation` instance, call `obj.before_set(parser, section, option, value)`.
    """
    ...

  def before_read(self, parser: _Parser, section: _SectionName, option: str, value: str) -> str:
    """
    Before read for `Interpolation`. For a `Interpolation` instance, call `obj.before_read(parser, section, option, value)`.
    """
    ...

  def before_write(self, parser: _Parser, section: _SectionName, option: str, value: str) -> str:
    """
    Before write for `Interpolation`. For a `Interpolation` instance, call `obj.before_write(parser, section, option, value)`.
    """
    ...

class BasicInterpolation(Interpolation):
  """
  Interpolation as implemented in the classic ConfigParser.
  """

class ExtendedInterpolation(Interpolation):
  """
  Advanced variant of interpolation, supports the syntax used by `zc.buildout`. Enables interpolation between sections.
  """

class LegacyInterpolation(Interpolation):
  """
  Deprecated interpolation used in old versions of ConfigParser. Use BasicInterpolation or ExtendedInterpolation instead.
  """

  def before_get(self, parser: _Parser, section: _SectionName, option: str, value: str, vars: _Section) -> str:
    """
    Before get for `LegacyInterpolation`. For a `LegacyInterpolation` instance, call `obj.before_get(parser, section, option, value, vars)`.
    """
    ...

class RawConfigParser(_Parser):
  """
  ConfigParser that does not do interpolation.
  """

  SECTCRE: Pattern[str]
  """
  Read `value.SECTCRE` on a `RawConfigParser` instance. The annotated type is `Pattern[str]`.
  """

  OPTCRE: ClassVar[Pattern[str]]
  """
  Class attribute. Access it on the class with `configparser.RawConfigParser.OPTCRE`.
  """

  OPTCRE_NV: ClassVar[Pattern[str]]
  """
  Class attribute. Access it on the class with `configparser.RawConfigParser.OPTCRE_NV`.
  """

  NONSPACECRE: ClassVar[Pattern[str]]
  """
  Class attribute. Access it on the class with `configparser.RawConfigParser.NONSPACECRE`.
  """

  BOOLEAN_STATES: ClassVar[Mapping[str, bool]]
  """
  Class attribute. Access it on the class with `configparser.RawConfigParser.BOOLEAN_STATES`.
  """

  default_section: str
  """
  Read `value.default_section` on a `RawConfigParser` instance. The annotated type is `str`.
  """

  def defaults(self) -> _Section:
    """
    Returns `self._defaults`.
    """
    ...

  def sections(self) -> _SectionNameList:
    """
    Return a list of section names, excluding [DEFAULT]
    """
    ...

  def add_section(self, section: _SectionName) -> None:
    """
    Create a new section in the configuration.
    """
    ...

  def has_section(self, section: _SectionName) -> bool:
    """
    Indicate whether the named section is present in the configuration.
    """
    ...

  def options(self, section: _SectionName) -> list[str]:
    """
    Return a list of option names for the given section name.
    """
    ...

  def has_option(self, section: _SectionName, option: str) -> bool:
    """
    Check for the existence of a given option in a given section. If the specified `section` is None or an empty string, DEFAULT is assumed. If the specified `section` does not exist, returns False.
    """
    ...

  def read(self, filenames: GenericPath[AnyStr], encoding: str | None=None) -> list[AnyStr]:
    """
    Read and parse a filename or an iterable of filenames.
    """
    ...

  def read(self, filenames: Iterable[StrPath], encoding: str | None=None) -> list[str]:
    """
    Read and parse a filename or an iterable of filenames.
    """
    ...

  def read(self, filenames: Iterable[BytesPath], encoding: str | None=None) -> list[bytes]:
    """
    Read and parse a filename or an iterable of filenames.
    """
    ...

  def read(self, filenames: Iterable[StrOrBytesPath], encoding: str | None=None) -> list[str | bytes]:
    """
    Read and parse a filename or an iterable of filenames.
    """
    ...

  def read_file(self, f: Iterable[str], source: str | None=None) -> None:
    """
    Like read() but the argument must be a file-like object.
    """
    ...

  def read_string(self, string: str, source: str='<string>') -> None:
    """
    Read configuration from a given string.
    """
    ...

  def read_dict(self, dictionary: Mapping[str, Mapping[str, Any]], source: str='<dict>') -> None:
    """
    Read configuration from a dictionary.
    """
    ...

  def readfp(self, fp: Iterable[str], filename: str | None=None) -> None:
    """
    Deprecated, use read_file instead.
    """
    ...

  def getint(self, section: _SectionName, option: str, *, raw: bool=False, vars: _Section | None=None) -> int:
    """
    Returns `self._get_conv(section, option, int, raw=raw, vars=vars, fallback=fallback, **kwargs)`.
    """
    ...

  def getint(self, section: _SectionName, option: str, *, raw: bool=False, vars: _Section | None=None, fallback: _T) -> int | _T:
    """
    Returns `self._get_conv(section, option, int, raw=raw, vars=vars, fallback=fallback, **kwargs)`.
    """
    ...

  def getfloat(self, section: _SectionName, option: str, *, raw: bool=False, vars: _Section | None=None) -> float:
    """
    Returns `self._get_conv(section, option, float, raw=raw, vars=vars, fallback=fallback, **kwargs)`.
    """
    ...

  def getfloat(self, section: _SectionName, option: str, *, raw: bool=False, vars: _Section | None=None, fallback: _T) -> float | _T:
    """
    Returns `self._get_conv(section, option, float, raw=raw, vars=vars, fallback=fallback, **kwargs)`.
    """
    ...

  def getboolean(self, section: _SectionName, option: str, *, raw: bool=False, vars: _Section | None=None) -> bool:
    """
    Returns `self._get_conv(section, option, self._convert_to_boolean, raw=raw, vars=vars, fallback=fallback, **kwargs)`.
    """
    ...

  def getboolean(self, section: _SectionName, option: str, *, raw: bool=False, vars: _Section | None=None, fallback: _T) -> bool | _T:
    """
    Returns `self._get_conv(section, option, self._convert_to_boolean, raw=raw, vars=vars, fallback=fallback, **kwargs)`.
    """
    ...

  def get(self, section: _SectionName, option: str, *, raw: bool=False, vars: _Section | None=None) -> str | MaybeNone:
    """
    Get an option value for a given section.
    """
    ...

  def get(self, section: _SectionName, option: str, *, raw: bool=False, vars: _Section | None=None, fallback: _T) -> str | _T | MaybeNone:
    """
    Get an option value for a given section.
    """
    ...

  def items(self, *, raw: bool=False, vars: _Section | None=None) -> ItemsView[str, SectionProxy]:
    """
    Return a list of (name, value) tuples for each option in a section.
    """
    ...

  def items(self, section: _SectionName, raw: bool=False, vars: _Section | None=None) -> list[tuple[str, str]]:
    """
    Return a list of (name, value) tuples for each option in a section.
    """
    ...

  def set(self, section: _SectionName, option: str, value: str | None=None) -> None:
    """
    Set an option.
    """
    ...

  def write(self, fp: SupportsWrite[str], space_around_delimiters: bool=True) -> None:
    """
    Write an .ini-format representation of the configuration state.
    """
    ...

  def remove_option(self, section: _SectionName, option: str) -> bool:
    """
    Remove an option.
    """
    ...

  def remove_section(self, section: _SectionName) -> bool:
    """
    Remove a file section.
    """
    ...

  def optionxform(self, optionstr: str) -> str:
    """
    Returns `optionstr.lower()`.
    """
    ...

  converters: ConverterMapping
  """
  Returns `self._converters`.
  """

class ConfigParser(RawConfigParser):
  """
  ConfigParser implementing interpolation.
  """

  def get(self, section: _SectionName, option: str, *, raw: bool=False, vars: _Section | None=None) -> str:
    """
    Get an *option* value for the named *section*.  If *vars* is provided, it must be a dictionary.  The *option* is looked up in *vars* (if provided), *section*, and in *DEFAULTSECT* in that order.  If the key is not found and *fallback* is provided, it is used as a fallback value.  `None` can be provided as a *fallback* value.
    """
    ...

  def get(self, section: _SectionName, option: str, *, raw: bool=False, vars: _Section | None=None, fallback: _T) -> str | _T:
    """
    Get an *option* value for the named *section*.  If *vars* is provided, it must be a dictionary.  The *option* is looked up in *vars* (if provided), *section*, and in *DEFAULTSECT* in that order.  If the key is not found and *fallback* is provided, it is used as a fallback value.  `None` can be provided as a *fallback* value.
    """
    ...

class SafeConfigParser(ConfigParser):
  """
  ConfigParser alias for backwards compatibility purposes.
  """

class SectionProxy:
  """
  A proxy for a single section from a parser.
  """

  parser: RawConfigParser
  """
  Returns `self._parser`.
  """

  name: str
  """
  Returns `self._name`.
  """

  def get(self, option: str, fallback: None=None, *, raw: bool=False, vars: _Section | None=None, _impl: Any | None=None, **kwargs: Any) -> str | None:
    """
    Get an option value.
    """
    ...

  def get(self, option: str, fallback: _T, *, raw: bool=False, vars: _Section | None=None, _impl: Any | None=None, **kwargs: Any) -> str | _T:
    """
    Get an option value.
    """
    ...

  def getint(self, option: str, *, raw: bool=False, vars: _Section | None=None) -> int | None:
    """
    A convenience method which coerces the *option* in the specified *section* to an integer. See `get` for explanation of *raw*, *vars* and *fallback*.
    """
    ...

  def getint(self, option: str, fallback: _T=..., *, raw: bool=False, vars: _Section | None=None) -> int | _T:
    """
    A convenience method which coerces the *option* in the specified *section* to an integer. See `get` for explanation of *raw*, *vars* and *fallback*.
    """
    ...

  def getfloat(self, option: str, *, raw: bool=False, vars: _Section | None=None) -> float | None:
    """
    A convenience method which coerces the *option* in the specified *section* to a floating-point number. See `get` for explanation of *raw*, *vars* and *fallback*.
    """
    ...

  def getfloat(self, option: str, fallback: _T=..., *, raw: bool=False, vars: _Section | None=None) -> float | _T:
    """
    A convenience method which coerces the *option* in the specified *section* to a floating-point number. See `get` for explanation of *raw*, *vars* and *fallback*.
    """
    ...

  def getboolean(self, option: str, *, raw: bool=False, vars: _Section | None=None) -> bool | None:
    """
    A convenience method which coerces the *option* in the specified *section* to a Boolean value. Note that the accepted values for the option are `'1'`, `'yes'`, `'true'`, and `'on'`, which cause this method to return `True`, and `'0'`, `'no'`, `'false'`, and `'off'`, which cause it to return `False`. These string values are checked in a case-insensitive manner. Any other value will cause it to raise `ValueError`.
    """
    ...

  def getboolean(self, option: str, fallback: _T=..., *, raw: bool=False, vars: _Section | None=None) -> bool | _T:
    """
    A convenience method which coerces the *option* in the specified *section* to a Boolean value. Note that the accepted values for the option are `'1'`, `'yes'`, `'true'`, and `'on'`, which cause this method to return `True`, and `'0'`, `'no'`, `'false'`, and `'off'`, which cause it to return `False`. These string values are checked in a case-insensitive manner. Any other value will cause it to raise `ValueError`.
    """
    ...

class ConverterMapping:
  """
  Enables reuse of get*() methods between the parser and section proxies.
  """

  GETTERCRE: ClassVar[Pattern[Any]]
  """
  Class attribute. Access it on the class with `configparser.ConverterMapping.GETTERCRE`.
  """

class Error(Exception):
  """
  Base class for ConfigParser exceptions.
  """

  message: str
  """
  Read `value.message` on a `Error` instance. The annotated type is `str`.
  """

class NoSectionError(Error):
  """
  Raised when no section matches a requested option.
  """

  section: _SectionName
  """
  Read `value.section` on a `NoSectionError` instance. The annotated type is `_SectionName`.
  """

class DuplicateSectionError(Error):
  """
  Raised when a section is repeated in an input source.
  """

  section: _SectionName
  """
  Read `value.section` on a `DuplicateSectionError` instance. The annotated type is `_SectionName`.
  """

  source: str | None
  """
  Read `value.source` on a `DuplicateSectionError` instance. Handle `None` before using the value.
  """

  lineno: int | None
  """
  Read `value.lineno` on a `DuplicateSectionError` instance. Handle `None` before using the value.
  """

class DuplicateOptionError(Error):
  """
  Raised by strict parsers when an option is repeated in an input source.
  """

  section: _SectionName
  """
  Read `value.section` on a `DuplicateOptionError` instance. The annotated type is `_SectionName`.
  """

  option: str
  """
  Read `value.option` on a `DuplicateOptionError` instance. The annotated type is `str`.
  """

  source: str | None
  """
  Read `value.source` on a `DuplicateOptionError` instance. Handle `None` before using the value.
  """

  lineno: int | None
  """
  Read `value.lineno` on a `DuplicateOptionError` instance. Handle `None` before using the value.
  """

class NoOptionError(Error):
  """
  A requested option was not found.
  """

  section: _SectionName
  """
  Read `value.section` on a `NoOptionError` instance. The annotated type is `_SectionName`.
  """

  option: str
  """
  Read `value.option` on a `NoOptionError` instance. The annotated type is `str`.
  """

class InterpolationError(Error):
  """
  Base class for interpolation-related exceptions.
  """

  section: _SectionName
  """
  Read `value.section` on a `InterpolationError` instance. The annotated type is `_SectionName`.
  """

  option: str
  """
  Read `value.option` on a `InterpolationError` instance. The annotated type is `str`.
  """

class InterpolationDepthError(InterpolationError):
  """
  Raised when substitutions are nested too deeply.
  """

class InterpolationMissingOptionError(InterpolationError):
  """
  A string substitution required a setting which was not available.
  """

  reference: str
  """
  Read `value.reference` on a `InterpolationMissingOptionError` instance. The annotated type is `str`.
  """

class InterpolationSyntaxError(InterpolationError):
  """
  Raised when the source text contains invalid syntax.
  """

class ParsingError(Error):
  """
  Raised when a configuration file does not follow legal syntax.
  """

  source: str
  """
  Read `value.source` on a `ParsingError` instance. The annotated type is `str`.
  """

  errors: list[tuple[int, str]]
  """
  Read `value.errors` on a `ParsingError` instance. The annotated type is `list[tuple[int, str]]`.
  """

  def combine(self, others: Iterable[ParsingError]) -> ParsingError:
    """
    Combine for `ParsingError`. For a `ParsingError` instance, call `obj.combine(others)`.
    """
    ...

  def append(self, lineno: int, line: str) -> None:
    """
    Append for `ParsingError`. For a `ParsingError` instance, call `obj.append(lineno, line)`.
    """
    ...

  filename: str
  """
  Filename exposed by `ParsingError`. Read it from the instance as `obj.filename`.
  """

  def filename(self, value: str) -> None:
    """
    Filename for `ParsingError`. For a `ParsingError` instance, call `obj.filename(value)`.
    """
    ...

class MissingSectionHeaderError(ParsingError):
  """
  Raised when a key-value pair is found before any section header.
  """

  lineno: int
  """
  Read `value.lineno` on a `MissingSectionHeaderError` instance. The annotated type is `int`.
  """

  line: str
  """
  Read `value.line` on a `MissingSectionHeaderError` instance. The annotated type is `str`.
  """

class MultilineContinuationError(ParsingError):
  """
  Raised when a key without value is followed by continuation line
  """

  lineno: int
  """
  Read `value.lineno` on a `MultilineContinuationError` instance. The annotated type is `int`.
  """

  line: str
  """
  Read `value.line` on a `MultilineContinuationError` instance. The annotated type is `str`.
  """

class UnnamedSectionDisabledError(Error):
  """
  Raised when an attempt to use UNNAMED_SECTION is made with the feature disabled.
  """

  msg: str
  """
  Declared as `msg = 'Support for UNNAMED_SECTION is disabled.'`.
  """

class InvalidWriteError(Error):
  """
  Raised when attempting to write data that the parser would read back differently. ex: writing a key which begins with the section header pattern would read back as a new section
  """
