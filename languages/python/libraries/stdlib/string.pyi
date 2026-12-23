"""
A collection of string constants.
"""

whitespace: str
"""
Declared as `whitespace = ' \t\n\r\v\f'`.
"""

ascii_lowercase: str
"""
Declared as `ascii_lowercase = 'abcdefghijklmnopqrstuvwxyz'`.
"""

ascii_uppercase: str
"""
Declared as `ascii_uppercase = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'`.
"""

ascii_letters: LiteralString
"""
The concatenation of the `ascii_lowercase` and `ascii_uppercase` constants described below.  This value is not locale-dependent.
"""

digits: str
"""
Declared as `digits = '0123456789'`.
"""

hexdigits: str
"""
Declared as `hexdigits = '0123456789abcdefABCDEF'`.
"""

octdigits: str
"""
Declared as `octdigits = '01234567'`.
"""

punctuation: r
"""
Declared as `punctuation = r`.
"""

printable: LiteralString
"""
String of ASCII characters which are considered printable by Python. This is a combination of `digits`, `ascii_letters`,
"""

def capwords(s: StrOrLiteralStr, sep: StrOrLiteralStr | None=None) -> StrOrLiteralStr:
  """
  Split the argument into words using split, capitalize each word using capitalize, and join the capitalized words using join. If the optional second argument sep is absent or None, runs of whitespace characters are replaced by a single space and leading and trailing whitespace are removed, otherwise sep is used to split and join the words.
  """
  ...

class Template:
  """
  A string class for supporting $-substitutions.
  """

  template: str
  """
  This is the object passed to the constructor's *template* argument.  In general, you shouldn't change it, but read-only access is not enforced.
  """

  delimiter: ClassVar[str]
  """
  Class attribute. Access it on the class with `string.Template.delimiter`.
  """

  idpattern: ClassVar[str]
  """
  Class attribute. Access it on the class with `string.Template.idpattern`.
  """

  braceidpattern: ClassVar[str | None]
  """
  Read `value.braceidpattern` on a `Template` instance. Handle `None` before using the value.
  """

  flags: ClassVar[RegexFlag | None]
  """
  Read `value.flags` on a `Template` instance. Handle `None` before using the value.
  """

  flags: ClassVar[RegexFlag]
  """
  Class attribute. Access it on the class with `string.Template.flags`.
  """

  pattern: ClassVar[Pattern[str]]
  """
  Class attribute. Access it on the class with `string.Template.pattern`.
  """

  def substitute(self, mapping: Mapping[str, object]={}, /, **kwds: object) -> str:
    """
    Performs the template substitution, returning a new string.  *mapping* is any dictionary-like object with keys that match the placeholders in the template.  Alternatively, you can provide keyword arguments, where the keywords are the placeholders.  When both *mapping* and *kwds* are given and there are duplicates, the placeholders from *kwds* take precedence.
    """
    ...

  def safe_substitute(self, mapping: Mapping[str, object]={}, /, **kwds: object) -> str:
    """
    Like `substitute`, except that if placeholders are missing from *mapping* and *kwds*, instead of raising a `KeyError` exception, the original placeholder will appear in the resulting string intact.  Also, unlike with `substitute`, any other appearances of the `$` will simply return `$` instead of raising `ValueError`.
    """
    ...

  def get_identifiers(self) -> list[str]:
    """
    Returns a list of the valid identifiers in the template, in the order they first appear, ignoring any invalid identifiers.
    """
    ...

  def is_valid(self) -> bool:
    """
    Returns `False` if the template has invalid placeholders that will cause
    """
    ...

class Formatter:
  """
  Represents formatter in `string`. Use `format`, `vformat`, `parse` and `get_field` to work with an instance.
  """

  def format(self, format_string: LiteralString, /, *args: LiteralString, **kwargs: LiteralString) -> LiteralString:
    """
    The primary API method.  It takes a format string and an arbitrary set of positional and keyword arguments. It is just a wrapper that calls `vformat`.
    """
    ...

  def format(self, format_string: str, /, *args: Any, **kwargs: Any) -> str:
    """
    The primary API method.  It takes a format string and an arbitrary set of positional and keyword arguments. It is just a wrapper that calls `vformat`.
    """
    ...

  def vformat(self, format_string: LiteralString, args: Sequence[LiteralString], kwargs: Mapping[LiteralString, LiteralString]) -> LiteralString:
    """
    This function does the actual work of formatting.  It is exposed as a separate function for cases where you want to pass in a predefined dictionary of arguments, rather than unpacking and repacking the dictionary as individual arguments using the `*args` and `**kwargs` syntax.  `vformat` does the work of breaking up the format string into character data and replacement fields.  It calls the various methods described below.
    """
    ...

  def vformat(self, format_string: str, args: Sequence[Any], kwargs: Mapping[str, Any]) -> str:
    """
    This function does the actual work of formatting.  It is exposed as a separate function for cases where you want to pass in a predefined dictionary of arguments, rather than unpacking and repacking the dictionary as individual arguments using the `*args` and `**kwargs` syntax.  `vformat` does the work of breaking up the format string into character data and replacement fields.  It calls the various methods described below.
    """
    ...

  def parse(self, format_string: StrOrLiteralStr) -> Iterable[tuple[StrOrLiteralStr, StrOrLiteralStr | None, StrOrLiteralStr | None, StrOrLiteralStr | None]]:
    """
    Loop over the format_string and return an iterable of tuples (*literal_text*, *field_name*, *format_spec*, *conversion*).  This is used by `vformat` to break the string into either literal text, or replacement fields.
    """
    ...

  def get_field(self, field_name: str, args: Sequence[Any], kwargs: Mapping[str, Any]) -> Any:
    """
    Given *field_name*, convert it to an object to be formatted. Auto-numbering of *field_name* returned from `parse` is done by
    """
    ...

  def get_value(self, key: int | str, args: Sequence[Any], kwargs: Mapping[str, Any]) -> Any:
    """
    Retrieve a given field value.  The *key* argument will be either an integer or a string.  If it is an integer, it represents the index of the positional argument in *args*; if it is a string, then it represents a named argument in *kwargs*.
    """
    ...

  def check_unused_args(self, used_args: set[int | str], args: Sequence[Any], kwargs: Mapping[str, Any]) -> None:
    """
    Implement checking for unused arguments if desired.  The arguments to this function is the set of all argument keys that were actually referred to in the format string (integers for positional arguments, and strings for named arguments), and a reference to the *args* and *kwargs* that was passed to vformat.  The set of unused args can be calculated from these parameters.  `check_unused_args` is assumed to raise an exception if the check fails.
    """
    ...

  def format_field(self, value: Any, format_spec: str) -> Any:
    """
    Returns `format(value, format_spec)`.
    """
    ...

  def convert_field(self, value: Any, conversion: str | None) -> Any:
    """
    Converts the value (returned by `get_field`) given a conversion type (as in the tuple returned by the `parse` method).  The default version understands 's' (str), 'r' (repr) and 'a' (ascii) conversion types.
    """
    ...
