"""
Internationalization and localization support.
"""

class NullTranslations:
  """
  Takes an optional `file object` *fp*, which is ignored by the base class. Initializes "protected" instance variables *_info* and *_charset* which are set by derived classes, as well as *_fallback*, which is set through
  """

  def add_fallback(self, fallback: NullTranslations) -> None:
    """
    Add *fallback* as the fallback object for the current translation object. A translation object should consult the fallback if it cannot provide a translation for a given message.
    """
    ...

  def gettext(self, message: str) -> str:
    """
    If a fallback has been set, forward `!gettext` to the fallback. Otherwise, return *message*.  Overridden in derived classes.
    """
    ...

  def ngettext(self, msgid1: str, msgid2: str, n: int) -> str:
    """
    If a fallback has been set, forward `!ngettext` to the fallback. Otherwise, return *singular* if *n* is 1; return *plural* otherwise. Overridden in derived classes.
    """
    ...

  def pgettext(self, context: str, message: str) -> str:
    """
    If a fallback has been set, forward `pgettext` to the fallback. Otherwise, return the translated message.  Overridden in derived classes.
    """
    ...

  def npgettext(self, context: str, msgid1: str, msgid2: str, n: int) -> str:
    """
    If a fallback has been set, forward `npgettext` to the fallback. Otherwise, return the translated message.  Overridden in derived classes.
    """
    ...

  def info(self) -> dict[str, str]:
    """
    Return a dictionary containing the metadata found in the message catalog file.
    """
    ...

  def charset(self) -> str | None:
    """
    Return the encoding of the message catalog file.
    """
    ...

  def output_charset(self) -> str | None:
    """
    Output charset using `NullTranslations`. The result is returned as `str | None`.
    """
    ...

  def set_output_charset(self, charset: str) -> None:
    """
    Set output charset for `NullTranslations`.
    """
    ...

  def lgettext(self, message: str) -> str:
    """
    Lgettext for `NullTranslations`. For a `NullTranslations` instance, call `obj.lgettext(message)`.
    """
    ...

  def lngettext(self, msgid1: str, msgid2: str, n: int) -> str:
    """
    Lngettext for `NullTranslations`. For a `NullTranslations` instance, call `obj.lngettext(msgid1, msgid2, n)`.
    """
    ...

  def install(self, names: Container[str] | None=None) -> None:
    """
    This method installs `.gettext` into the built-in namespace, binding it to `_`.
    """
    ...

class GNUTranslations(NullTranslations):
  """
  Extends `NullTranslations` for gnu translations. Returned by `gettext.translation()`.
  """

  LE_MAGIC: int
  """
  Read `value.LE_MAGIC` on a `GNUTranslations` instance. The annotated type is `int`.
  """

  BE_MAGIC: int
  """
  Read `value.BE_MAGIC` on a `GNUTranslations` instance. The annotated type is `int`.
  """

  CONTEXT: str
  """
  Read `value.CONTEXT` on a `GNUTranslations` instance. The annotated type is `str`.
  """

  VERSIONS: Sequence[int]
  """
  Read `value.VERSIONS` on a `GNUTranslations` instance. The annotated type is `Sequence[int]`.
  """

def find(domain: str, localedir: StrPath | None=None, languages: Iterable[str] | None=None, all: Literal[False]=False) -> str | None:
  """
  This function implements the standard `.mo` file search algorithm.  It takes a *domain*, identical to what `textdomain` takes.  Optional *localedir* is as in `bindtextdomain`. Optional *languages* is a list of strings, where each string is a language code.
  """
  ...

def find(domain: str, localedir: StrPath | None=None, languages: Iterable[str] | None=None, *, all: Literal[True]) -> list[str]:
  """
  This function implements the standard `.mo` file search algorithm.  It takes a *domain*, identical to what `textdomain` takes.  Optional *localedir* is as in `bindtextdomain`. Optional *languages* is a list of strings, where each string is a language code.
  """
  ...

def find(domain: str, localedir: StrPath | None, languages: Iterable[str] | None, all: Literal[True]) -> list[str]:
  """
  This function implements the standard `.mo` file search algorithm.  It takes a *domain*, identical to what `textdomain` takes.  Optional *localedir* is as in `bindtextdomain`. Optional *languages* is a list of strings, where each string is a language code.
  """
  ...

def find(domain: str, localedir: StrPath | None=None, languages: Iterable[str] | None=None, all: bool=False) -> Any:
  """
  This function implements the standard `.mo` file search algorithm.  It takes a *domain*, identical to what `textdomain` takes.  Optional *localedir* is as in `bindtextdomain`. Optional *languages* is a list of strings, where each string is a language code.
  """
  ...

def translation(domain: str, localedir: StrPath | None=None, languages: Iterable[str] | None=None, class_: None=None, fallback: Literal[False]=False) -> GNUTranslations:
  """
  Return a `*Translations` instance based on the *domain*, *localedir*, and *languages*, which are first passed to `find` to get a list of the associated `.mo` file paths.  Instances with identical `.mo` file names are cached.  The actual class instantiated is *class_* if provided, otherwise `GNUTranslations`.  The class's constructor must take a single `file object` argument.
  """
  ...

def translation(domain: str, localedir: StrPath | None=None, languages: Iterable[str] | None=None, *, class_: Callable[[io.BufferedReader], _NullTranslationsT], fallback: Literal[False]=False) -> _NullTranslationsT:
  """
  Return a `*Translations` instance based on the *domain*, *localedir*, and *languages*, which are first passed to `find` to get a list of the associated `.mo` file paths.  Instances with identical `.mo` file names are cached.  The actual class instantiated is *class_* if provided, otherwise `GNUTranslations`.  The class's constructor must take a single `file object` argument.
  """
  ...

def translation(domain: str, localedir: StrPath | None, languages: Iterable[str] | None, class_: Callable[[io.BufferedReader], _NullTranslationsT], fallback: Literal[False]=False) -> _NullTranslationsT:
  """
  Return a `*Translations` instance based on the *domain*, *localedir*, and *languages*, which are first passed to `find` to get a list of the associated `.mo` file paths.  Instances with identical `.mo` file names are cached.  The actual class instantiated is *class_* if provided, otherwise `GNUTranslations`.  The class's constructor must take a single `file object` argument.
  """
  ...

def translation(domain: str, localedir: StrPath | None=None, languages: Iterable[str] | None=None, class_: Callable[[io.BufferedReader], NullTranslations] | None=None, fallback: bool=False) -> NullTranslations:
  """
  Return a `*Translations` instance based on the *domain*, *localedir*, and *languages*, which are first passed to `find` to get a list of the associated `.mo` file paths.  Instances with identical `.mo` file names are cached.  The actual class instantiated is *class_* if provided, otherwise `GNUTranslations`.  The class's constructor must take a single `file object` argument.
  """
  ...

def install(domain: str, localedir: StrPath | None=None, *, names: Container[str] | None=None) -> None:
  """
  This installs the function `!_` in Python's builtins namespace, based on *domain* and *localedir* which are passed to the function `translation`.
  """
  ...

def translation(domain: str, localedir: StrPath | None=None, languages: Iterable[str] | None=None, class_: None=None, fallback: Literal[False]=False, codeset: str | None=...) -> GNUTranslations:
  """
  Return a `*Translations` instance based on the *domain*, *localedir*, and *languages*, which are first passed to `find` to get a list of the associated `.mo` file paths.  Instances with identical `.mo` file names are cached.  The actual class instantiated is *class_* if provided, otherwise `GNUTranslations`.  The class's constructor must take a single `file object` argument.
  """
  ...

def translation(domain: str, localedir: StrPath | None=None, languages: Iterable[str] | None=None, *, class_: Callable[[io.BufferedReader], _NullTranslationsT], fallback: Literal[False]=False, codeset: str | None=...) -> _NullTranslationsT:
  """
  Return a `*Translations` instance based on the *domain*, *localedir*, and *languages*, which are first passed to `find` to get a list of the associated `.mo` file paths.  Instances with identical `.mo` file names are cached.  The actual class instantiated is *class_* if provided, otherwise `GNUTranslations`.  The class's constructor must take a single `file object` argument.
  """
  ...

def translation(domain: str, localedir: StrPath | None, languages: Iterable[str] | None, class_: Callable[[io.BufferedReader], _NullTranslationsT], fallback: Literal[False]=False, codeset: str | None=...) -> _NullTranslationsT:
  """
  Return a `*Translations` instance based on the *domain*, *localedir*, and *languages*, which are first passed to `find` to get a list of the associated `.mo` file paths.  Instances with identical `.mo` file names are cached.  The actual class instantiated is *class_* if provided, otherwise `GNUTranslations`.  The class's constructor must take a single `file object` argument.
  """
  ...

def translation(domain: str, localedir: StrPath | None=None, languages: Iterable[str] | None=None, class_: Callable[[io.BufferedReader], NullTranslations] | None=None, fallback: bool=False, codeset: str | None=...) -> NullTranslations:
  """
  Return a `*Translations` instance based on the *domain*, *localedir*, and *languages*, which are first passed to `find` to get a list of the associated `.mo` file paths.  Instances with identical `.mo` file names are cached.  The actual class instantiated is *class_* if provided, otherwise `GNUTranslations`.  The class's constructor must take a single `file object` argument.
  """
  ...

def install(domain: str, localedir: StrPath | None=None, names: Container[str] | None=None) -> None:
  """
  This installs the function `!_` in Python's builtins namespace, based on *domain* and *localedir* which are passed to the function `translation`.
  """
  ...

def install(domain: str, localedir: StrPath | None, codeset: str | None, /, names: Container[str] | None=None) -> None:
  """
  This installs the function `!_` in Python's builtins namespace, based on *domain* and *localedir* which are passed to the function `translation`.
  """
  ...

def install(domain: str, localedir: StrPath | None=None, *, codeset: str | None, names: Container[str] | None=None) -> None:
  """
  This installs the function `!_` in Python's builtins namespace, based on *domain* and *localedir* which are passed to the function `translation`.
  """
  ...

def textdomain(domain: str | None=None) -> str:
  """
  Change or query the current global domain.  If *domain* is `None`, then the current global domain is returned, otherwise the global domain is set to *domain*, which is returned.
  """
  ...

def bindtextdomain(domain: str, localedir: StrPath | None=None) -> str:
  """
  Bind the *domain* to the locale directory *localedir*.  More concretely,
  """
  ...

def dgettext(domain: str, message: str) -> str:
  """
  Like `.gettext`, but look the message up in the specified *domain*.
  """
  ...

def dngettext(domain: str, msgid1: str, msgid2: str, n: int) -> str:
  """
  Like `ngettext`, but look the message up in the specified *domain*.
  """
  ...

def gettext(message: str) -> str:
  """
  Return the localized translation of *message*, based on the current global domain, language, and locale directory.  This function is usually aliased as
  """
  ...

def ngettext(msgid1: str, msgid2: str, n: int) -> str:
  """
  Like `.gettext`, but consider plural forms. If a translation is found, apply the plural formula to *n*, and return the resulting message (some languages have more than two plural forms). If no translation is found, return *singular* if *n* is 1; return *plural* otherwise.
  """
  ...

def pgettext(context: str, message: str) -> str:
  """
  Returns `dpgettext(_current_domain, context, message)`.
  """
  ...

def dpgettext(domain: str, context: str, message: str) -> str:
  """
  Dpgettext for `gettext`. Call `gettext.dpgettext(domain, context, message)`.
  """
  ...

def npgettext(context: str, msgid1: str, msgid2: str, n: int) -> str:
  """
  Returns `dnpgettext(_current_domain, context, msgid1, msgid2, n)`.
  """
  ...

def dnpgettext(domain: str, context: str, msgid1: str, msgid2: str, n: int) -> str:
  """
  Similar to the corresponding functions without the `p` in the prefix (that is, `gettext`, `dgettext`, `ngettext`, `dngettext`), but the translation is restricted to the given message *context*.
  """
  ...

def lgettext(message: str) -> str:
  """
  Lgettext for `gettext`. Call `gettext.lgettext(message)`.
  """
  ...

def ldgettext(domain: str, message: str) -> str:
  """
  Ldgettext for `gettext`. Call `gettext.ldgettext(domain, message)`.
  """
  ...

def lngettext(msgid1: str, msgid2: str, n: int) -> str:
  """
  Lngettext for `gettext`. Call `gettext.lngettext(msgid1, msgid2, n)`.
  """
  ...

def ldngettext(domain: str, msgid1: str, msgid2: str, n: int) -> str:
  """
  Ldngettext for `gettext`. Call `gettext.ldngettext(domain, msgid1, msgid2, n)`.
  """
  ...

def bind_textdomain_codeset(domain: str, codeset: str | None=None) -> str:
  """
  Bind textdomain codeset for `gettext`. Call `gettext.bind_textdomain_codeset(domain, codeset)`.
  """
  ...

Catalog: translation
"""
Declared as `Catalog = translation`.
"""

def c2py(plural: str) -> Callable[[int], int]:
  """
  Gets a C expression as used in PO files for plural forms and returns a Python function that implements an equivalent expression.
  """
  ...
