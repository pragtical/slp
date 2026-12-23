"""
Removed in Python 3.12. Import `distutils.fancy_getopt` for fancy getopt support. Its public interface includes `FancyGetopt`, `wrap_text`, `translate_longopt` and `OptionDummy`.
"""

longopt_pat: Any
"""
Declared as `longopt_pat = r'[a-zA-Z](?:[a-zA-Z0-9-]*)'`.
"""

longopt_re: Pattern[str]
"""
Access `distutils.fancy_getopt.longopt_re` as a `Pattern[str]` value after importing `distutils.fancy_getopt`.
"""

neg_alias_re: Pattern[str]
"""
Access `distutils.fancy_getopt.neg_alias_re` as a `Pattern[str]` value after importing `distutils.fancy_getopt`.
"""

longopt_xlate: dict[int, int]
"""
Access `distutils.fancy_getopt.longopt_xlate` as a `dict[int, int]` value after importing `distutils.fancy_getopt`.
"""

class FancyGetopt:
  """
  Wrapper around the standard 'getopt()' module that provides some handy extra functionality: * short and long options are tied together * options have help strings, and help text can be assembled from them * options set attributes of a passed-in object * boolean options can have "negative aliases" -- eg. if --quiet is the "negative alias" of --verbose, then "--quiet" on the command line sets 'verbose' to false
  """

  def getopt(self, args: _SliceableT[_StrSequenceT_co] | None=None, object: None=None) -> tuple[_StrSequenceT_co, OptionDummy]:
    """
    Parse command-line options in args. Store as attributes on object.
    """
    ...

  def getopt(self, args: _SliceableT[_StrSequenceT_co] | None, object: Any) -> _StrSequenceT_co:
    """
    Parse command-line options in args. Store as attributes on object.
    """
    ...

  def get_option_order(self) -> list[tuple[str, str]]:
    """
    Returns the list of (option, value) tuples processed by the previous run of 'getopt()'. Raises RuntimeError if 'getopt()' hasn't been called yet.
    """
    ...

  def generate_help(self, header: str | None=None) -> list[str]:
    """
    Generate help text (a list of strings, one per suggested line of output) from the option table for this FancyGetopt object.
    """
    ...

def fancy_getopt(options: list[_Option], negative_opt: Mapping[_Option, _Option], object: None, args: _SliceableT[_StrSequenceT_co] | None) -> tuple[_StrSequenceT_co, OptionDummy]:
  """
  Fancy getopt for `fancy_getopt`. For a `fancy_getopt` instance, call `obj.fancy_getopt(options, negative_opt, object, args)`.
  """
  ...

def fancy_getopt(options: list[_Option], negative_opt: Mapping[_Option, _Option], object: Any, args: _SliceableT[_StrSequenceT_co] | None) -> _StrSequenceT_co:
  """
  Fancy getopt for `fancy_getopt`. For a `fancy_getopt` instance, call `obj.fancy_getopt(options, negative_opt, object, args)`.
  """
  ...

WS_TRANS: dict[int, str]
"""
Reference `distutils.fancy_getopt.WS_TRANS` by name instead of assuming a particular numeric value. Check availability with `hasattr(distutils.fancy_getopt, 'WS_TRANS')` on other platforms.
"""

def wrap_text(text: str, width: int) -> list[str]:
  """
  Split 'text' into multiple lines of no more than 'width' characters each, and return the list of strings that results.
  """
  ...

def translate_longopt(opt: str) -> str:
  """
  Convert a long option name to a valid Python identifier by changing "-" to "_".
  """
  ...

class OptionDummy:
  """
  Dummy class just used as a place to hold command-line option values as instance attributes.
  """
