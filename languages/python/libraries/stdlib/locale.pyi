"""
Locale support module.
"""

class Error(Exception):
  """
  Common base class for all non-exit exceptions.
  """

def getdefaultlocale(envvars: tuple[_str, ...]=('LC_ALL', 'LC_CTYPE', 'LANG', 'LANGUAGE')) -> tuple[_str | None, _str | None]:
  """
  Tries to determine the default locale settings and returns them as tuple (language code, encoding).
  """
  ...

def getlocale(category: int=...) -> tuple[_str | None, _str | None]:
  """
  Returns the current setting for the given locale category as tuple (language code, encoding).
  """
  ...

def setlocale(category: int, locale: _str | Iterable[_str | None] | None=None) -> _str:
  """
  Set the locale for the given category. The locale can be a string, an iterable of two strings (language code and encoding), or None.
  """
  ...

def getpreferredencoding(do_setlocale: bool=True) -> _str:
  """
  Return the charset that the user is likely using, according to the system configuration.
  """
  ...

def normalize(localename: _str) -> _str:
  """
  Returns a normalized locale code for the given locale name.
  """
  ...

def resetlocale(category: int=...) -> None:
  """
  Sets the locale for category to the default setting.
  """
  ...

def format(percent: _str, value: float | Decimal, grouping: bool=False, monetary: bool=False, *additional: Any) -> _str:
  """
  Deprecated, use format_string instead.
  """
  ...

def format_string(f: _str, val: Any, grouping: bool=False, monetary: bool=False) -> _str:
  """
  Formats a string in the same way that the % formatting would use, but takes the current locale into account.
  """
  ...

def currency(val: float | Decimal, symbol: bool=True, grouping: bool=False, international: bool=False) -> _str:
  """
  Formats val according to the currency settings in the current locale.
  """
  ...

def delocalize(string: _str) -> _str:
  """
  Parses a string as a normalized number according to the locale settings.
  """
  ...

def localize(string: _str, grouping: bool=False, monetary: bool=False) -> _str:
  """
  Parses a string as locale number according to the locale settings.
  """
  ...

def atof(string: _str, func: Callable[[_str], float]=...) -> float:
  """
  Parses a string as a float according to the locale settings.
  """
  ...

def atoi(string: _str) -> int:
  """
  Converts a string to an integer according to the locale settings.
  """
  ...

def str(val: float) -> _str:
  """
  Convert float to string, taking the locale into account.
  """
  ...

locale_alias: dict[_str, _str]
"""
Access `locale.locale_alias` as a `dict[_str, _str]` value after importing `locale`.
"""

locale_encoding_alias: dict[_str, _str]
"""
Access `locale.locale_encoding_alias` as a `dict[_str, _str]` value after importing `locale`.
"""

windows_locale: dict[int, _str]
"""
Access `locale.windows_locale` as a `dict[int, _str]` value after importing `locale`.
"""

CHAR_MAX: int
"""
Declared as `CHAR_MAX = 127`. Use the symbolic name because values can differ between platforms or releases.
"""

LC_ALL: int
"""
Combination of all locale settings.  If this flag is used when the locale is changed, setting the locale for all categories is attempted. If that fails for any category, no category is changed at all.  When the locale is retrieved using this flag, a string indicating the setting for all categories is returned. This string can be later used to restore the settings.
"""

LC_COLLATE: int
"""
Locale category for sorting strings.  The functions `strcoll` and
"""

LC_CTYPE: int
"""
Locale category for the character type functions.  Most importantly, this category defines the text encoding, i.e. how bytes are interpreted as Unicode codepoints.  See `538` and `540` for how this variable might be automatically coerced to `C.UTF-8` to avoid issues created by invalid settings in containers or incompatible settings passed over remote SSH connections.
"""

LC_MONETARY: int
"""
Locale category for formatting of monetary values.  The available options are available from the `localeconv` function.
"""

LC_NUMERIC: int
"""
Locale category for formatting numbers.  The functions `format_string`,
"""

LC_TIME: int
"""
Locale category for the formatting of time.  The function `time.strftime` follows these conventions.
"""

def localeconv() -> _LocaleConv:
  """
  Call `locale.localeconv()`. The annotated result is `_LocaleConv`.
  """
  ...

def strcoll(os1: str, os2: str, /) -> int:
  """
  Compares two strings according to the current `LC_COLLATE` setting. As any other compare function, returns a negative, or a positive value, or `0`, depending on whether *string1* collates before or after *string2* or is equal to it.
  """
  ...

def strxfrm(string: str, /) -> str:
  """
  Transforms a string to one that can be used in locale-aware comparisons.  For example, `strxfrm(s1) < strxfrm(s2)` is equivalent to `strcoll(s1, s2) < 0`.  This function can be used when the same string is compared repeatedly, e.g. when collating a sequence of strings.
  """
  ...

def getencoding() -> str:
  """
  Call `locale.getencoding()`. The annotated result is `str`.
  """
  ...

ABDAY_1: int
"""
Get the abbreviated name of the n-th day of the week.
"""

ABDAY_2: int
"""
Reference `locale.ABDAY_2` by name instead of assuming a particular numeric value. Check availability with `hasattr(locale, 'ABDAY_2')` on other platforms.
"""

ABDAY_3: int
"""
Reference `locale.ABDAY_3` by name instead of assuming a particular numeric value. Check availability with `hasattr(locale, 'ABDAY_3')` on other platforms.
"""

ABDAY_4: int
"""
Reference `locale.ABDAY_4` by name instead of assuming a particular numeric value. Check availability with `hasattr(locale, 'ABDAY_4')` on other platforms.
"""

ABDAY_5: int
"""
Reference `locale.ABDAY_5` by name instead of assuming a particular numeric value. Check availability with `hasattr(locale, 'ABDAY_5')` on other platforms.
"""

ABDAY_6: int
"""
Reference `locale.ABDAY_6` by name instead of assuming a particular numeric value. Check availability with `hasattr(locale, 'ABDAY_6')` on other platforms.
"""

ABDAY_7: int
"""
Reference `locale.ABDAY_7` by name instead of assuming a particular numeric value. Check availability with `hasattr(locale, 'ABDAY_7')` on other platforms.
"""

ABMON_1: int
"""
Reference `locale.ABMON_1` by name instead of assuming a particular numeric value. Check availability with `hasattr(locale, 'ABMON_1')` on other platforms.
"""

ABMON_2: int
"""
Reference `locale.ABMON_2` by name instead of assuming a particular numeric value. Check availability with `hasattr(locale, 'ABMON_2')` on other platforms.
"""

ABMON_3: int
"""
Reference `locale.ABMON_3` by name instead of assuming a particular numeric value. Check availability with `hasattr(locale, 'ABMON_3')` on other platforms.
"""

ABMON_4: int
"""
Reference `locale.ABMON_4` by name instead of assuming a particular numeric value. Check availability with `hasattr(locale, 'ABMON_4')` on other platforms.
"""

ABMON_5: int
"""
Reference `locale.ABMON_5` by name instead of assuming a particular numeric value. Check availability with `hasattr(locale, 'ABMON_5')` on other platforms.
"""

ABMON_6: int
"""
Reference `locale.ABMON_6` by name instead of assuming a particular numeric value. Check availability with `hasattr(locale, 'ABMON_6')` on other platforms.
"""

ABMON_7: int
"""
Reference `locale.ABMON_7` by name instead of assuming a particular numeric value. Check availability with `hasattr(locale, 'ABMON_7')` on other platforms.
"""

ABMON_8: int
"""
Reference `locale.ABMON_8` by name instead of assuming a particular numeric value. Check availability with `hasattr(locale, 'ABMON_8')` on other platforms.
"""

ABMON_9: int
"""
Reference `locale.ABMON_9` by name instead of assuming a particular numeric value. Check availability with `hasattr(locale, 'ABMON_9')` on other platforms.
"""

ABMON_10: int
"""
Reference `locale.ABMON_10` by name instead of assuming a particular numeric value. Check availability with `hasattr(locale, 'ABMON_10')` on other platforms.
"""

ABMON_11: int
"""
Reference `locale.ABMON_11` by name instead of assuming a particular numeric value. Check availability with `hasattr(locale, 'ABMON_11')` on other platforms.
"""

ABMON_12: int
"""
Reference `locale.ABMON_12` by name instead of assuming a particular numeric value. Check availability with `hasattr(locale, 'ABMON_12')` on other platforms.
"""

ALT_DIGITS: int
"""
Get a string consisting of up to 100 semicolon-separated symbols used to represent the values 0 to 99 in a locale-specific way. In most locales this is an empty string.
"""

AM_STR: int
"""
Reference `locale.AM_STR` by name instead of assuming a particular numeric value. Check availability with `hasattr(locale, 'AM_STR')` on other platforms.
"""

CODESET: int
"""
Get a string with the name of the character encoding used in the selected locale.
"""

CRNCYSTR: int
"""
Get the currency symbol, preceded by "-" if the symbol should appear before the value, "+" if the symbol should appear after the value, or "." if the symbol should replace the radix character.
"""

D_FMT: int
"""
Get a string that can be used as a format string for `time.strftime` to represent a date in a locale-specific way.
"""

D_T_FMT: int
"""
Get a string that can be used as a format string for `time.strftime` to represent date and time in a locale-specific way.
"""

DAY_1: int
"""
Get the name of the n-th day of the week.
"""

DAY_2: int
"""
Reference `locale.DAY_2` by name instead of assuming a particular numeric value. Check availability with `hasattr(locale, 'DAY_2')` on other platforms.
"""

DAY_3: int
"""
Reference `locale.DAY_3` by name instead of assuming a particular numeric value. Check availability with `hasattr(locale, 'DAY_3')` on other platforms.
"""

DAY_4: int
"""
Reference `locale.DAY_4` by name instead of assuming a particular numeric value. Check availability with `hasattr(locale, 'DAY_4')` on other platforms.
"""

DAY_5: int
"""
Reference `locale.DAY_5` by name instead of assuming a particular numeric value. Check availability with `hasattr(locale, 'DAY_5')` on other platforms.
"""

DAY_6: int
"""
Reference `locale.DAY_6` by name instead of assuming a particular numeric value. Check availability with `hasattr(locale, 'DAY_6')` on other platforms.
"""

DAY_7: int
"""
Reference `locale.DAY_7` by name instead of assuming a particular numeric value. Check availability with `hasattr(locale, 'DAY_7')` on other platforms.
"""

ERA: int
"""
Get a string which describes how years are counted and displayed for each era in a locale.
"""

ERA_D_FMT: int
"""
Get a format string for `time.strftime` to represent a date in a locale-specific era-based way.
"""

ERA_D_T_FMT: int
"""
Get a format string for `time.strftime` to represent date and time in a locale-specific era-based way.
"""

ERA_T_FMT: int
"""
Get a format string for `time.strftime` to represent a time in a locale-specific era-based way.
"""

LC_MESSAGES: int
"""
Locale category for message display. Python currently does not support application specific locale-aware messages.  Messages displayed by the operating system, like those returned by `os.strerror` might be affected by this category.
"""

MON_1: int
"""
Reference `locale.MON_1` by name instead of assuming a particular numeric value. Check availability with `hasattr(locale, 'MON_1')` on other platforms.
"""

MON_2: int
"""
Reference `locale.MON_2` by name instead of assuming a particular numeric value. Check availability with `hasattr(locale, 'MON_2')` on other platforms.
"""

MON_3: int
"""
Reference `locale.MON_3` by name instead of assuming a particular numeric value. Check availability with `hasattr(locale, 'MON_3')` on other platforms.
"""

MON_4: int
"""
Reference `locale.MON_4` by name instead of assuming a particular numeric value. Check availability with `hasattr(locale, 'MON_4')` on other platforms.
"""

MON_5: int
"""
Reference `locale.MON_5` by name instead of assuming a particular numeric value. Check availability with `hasattr(locale, 'MON_5')` on other platforms.
"""

MON_6: int
"""
Reference `locale.MON_6` by name instead of assuming a particular numeric value. Check availability with `hasattr(locale, 'MON_6')` on other platforms.
"""

MON_7: int
"""
Reference `locale.MON_7` by name instead of assuming a particular numeric value. Check availability with `hasattr(locale, 'MON_7')` on other platforms.
"""

MON_8: int
"""
Reference `locale.MON_8` by name instead of assuming a particular numeric value. Check availability with `hasattr(locale, 'MON_8')` on other platforms.
"""

MON_9: int
"""
Reference `locale.MON_9` by name instead of assuming a particular numeric value. Check availability with `hasattr(locale, 'MON_9')` on other platforms.
"""

MON_10: int
"""
Reference `locale.MON_10` by name instead of assuming a particular numeric value. Check availability with `hasattr(locale, 'MON_10')` on other platforms.
"""

MON_11: int
"""
Reference `locale.MON_11` by name instead of assuming a particular numeric value. Check availability with `hasattr(locale, 'MON_11')` on other platforms.
"""

MON_12: int
"""
Reference `locale.MON_12` by name instead of assuming a particular numeric value. Check availability with `hasattr(locale, 'MON_12')` on other platforms.
"""

NOEXPR: int
"""
Get a regular expression that can be used with the `regex(3)` function to recognize a negative response to a yes/no question.
"""

PM_STR: int
"""
Reference `locale.PM_STR` by name instead of assuming a particular numeric value. Check availability with `hasattr(locale, 'PM_STR')` on other platforms.
"""

RADIXCHAR: int
"""
Get the radix character (decimal dot, decimal comma, etc.).
"""

T_FMT: int
"""
Get a string that can be used as a format string for `time.strftime` to represent a time in a locale-specific way.
"""

T_FMT_AMPM: int
"""
Get a format string for `time.strftime` to represent time in the am/pm format.
"""

THOUSEP: int
"""
Get the separator character for thousands (groups of three digits).
"""

YESEXPR: int
"""
Get a regular expression that can be used with the regex function to recognize a positive response to a yes/no question.
"""

def bind_textdomain_codeset(domain: str, codeset: str | None, /) -> str | None:
  """
  Call `locale.bind_textdomain_codeset(domain, codeset)`. Check for `None` before using the result.
  """
  ...

def bindtextdomain(domain: str, dir: StrPath | None, /) -> str:
  """
  Call `locale.bindtextdomain(domain, dir)`. The annotated result is `str`.
  """
  ...

def dcgettext(domain: str | None, msg: str, category: int, /) -> str:
  """
  Call `locale.dcgettext(domain, msg, category)`. The annotated result is `str`.
  """
  ...

def dgettext(domain: str | None, msg: str, /) -> str:
  """
  Call `locale.dgettext(domain, msg)`. The annotated result is `str`.
  """
  ...

def gettext(msg: str, /) -> str:
  """
  Call `locale.gettext(msg)`. The annotated result is `str`.
  """
  ...

def nl_langinfo(key: int, /) -> str:
  """
  Return some locale-specific information as a string.  This function is not available on all systems, and the set of possible options might also vary across platforms.  The possible argument values are numbers, for which symbolic constants are available in the locale module.
  """
  ...

def textdomain(domain: str | None, /) -> str:
  """
  Call `locale.textdomain(domain)`. The annotated result is `str`.
  """
  ...
