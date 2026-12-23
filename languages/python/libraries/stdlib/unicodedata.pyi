"""
This module provides access to the Unicode Character Database which defines character properties for all Unicode characters. The data in this database is based on the UnicodeData.txt file version 16.0.0 which is publicly available from ftp://ftp.unicode.org/.
"""

ucd_3_2_0: UCD
"""
This is an object that has the same methods as the entire module, but uses the Unicode database version 3.2 instead, for applications that require this specific version of the Unicode database (such as IDNA).
"""

unidata_version: str
"""
The version of the Unicode database used in this module.
"""

def bidirectional(chr: str, /) -> str:
  """
  Returns the bidirectional class assigned to the character chr as string.
  """
  ...

def category(chr: str, /) -> str:
  """
  Returns the general category assigned to the character chr as string.
  """
  ...

def combining(chr: str, /) -> int:
  """
  Returns the canonical combining class assigned to the character chr as integer.
  """
  ...

def decimal(chr: str, /) -> int:
  """
  Converts a Unicode character into its equivalent decimal value.
  """
  ...

def decimal(chr: str, default: _T, /) -> int | _T:
  """
  Converts a Unicode character into its equivalent decimal value.
  """
  ...

def decomposition(chr: str, /) -> str:
  """
  Returns the character decomposition mapping assigned to the character chr as string.
  """
  ...

def digit(chr: str, /) -> int:
  """
  Converts a Unicode character into its equivalent digit value.
  """
  ...

def digit(chr: str, default: _T, /) -> int | _T:
  """
  Converts a Unicode character into its equivalent digit value.
  """
  ...

def east_asian_width(chr: str, /) -> _EastAsianWidth:
  """
  Returns the east asian width assigned to the character chr as string.
  """
  ...

def is_normalized(form: _NormalizationForm, unistr: str, /) -> bool:
  """
  Return whether the Unicode string unistr is in the normal form 'form'.
  """
  ...

def block(chr: str, /) -> str:
  """
  Block using `unicodedata`. The result is returned as `str`.
  """
  ...

def extended_pictographic(chr: str, /) -> bool:
  """
  Extended pictographic using `unicodedata`. The result is returned as `bool`.
  """
  ...

def grapheme_cluster_break(chr: str, /) -> str:
  """
  Return the Unicode grapheme boundary class of a character for use in segmentation.
  """
  ...

def indic_conjunct_break(chr: str, /) -> str:
  """
  Return the Unicode Indic conjunct break class used to determine grapheme boundaries.
  """
  ...

def isxidstart(chr: str, /) -> bool:
  """
  Isxidstart using `unicodedata`. The result is returned as `bool`.
  """
  ...

def isxidcontinue(chr: str, /) -> bool:
  """
  Isxidcontinue using `unicodedata`. The result is returned as `bool`.
  """
  ...

def iter_graphemes(unistr: str, start: int=0, end: int=sys.maxsize, /) -> Iterator[str]:
  """
  Iterate over user-perceived characters within the requested slice, grouping combining marks and other code points into grapheme clusters.
  """
  ...

def lookup(name: str | ReadOnlyBuffer, /) -> str:
  """
  Look up character by name.
  """
  ...

def mirrored(chr: str, /) -> int:
  """
  Returns the mirrored property assigned to the character chr as integer.
  """
  ...

def name(chr: str, /) -> str:
  """
  Returns the name assigned to the character chr as a string.
  """
  ...

def name(chr: str, default: _T, /) -> str | _T:
  """
  Returns the name assigned to the character chr as a string.
  """
  ...

def normalize(form: _NormalizationForm, unistr: str, /) -> str:
  """
  Return the normal form 'form' for the Unicode string unistr.
  """
  ...

def numeric(chr: str, /) -> float:
  """
  Converts a Unicode character into its equivalent numeric value.
  """
  ...

def numeric(chr: str, default: _T, /) -> float | _T:
  """
  Converts a Unicode character into its equivalent numeric value.
  """
  ...

class UCD:
  """
  Represents ucd in `unicodedata`. Use `bidirectional`, `category`, `combining` and `decimal` to work with an instance.
  """

  unidata_version: str
  """
  Read `value.unidata_version` on a `UCD` instance. The annotated type is `str`.
  """

  def bidirectional(self, chr: str, /) -> str:
    """
    Returns the bidirectional class assigned to the character chr as string.
    """
    ...

  def category(self, chr: str, /) -> str:
    """
    Returns the general category assigned to the character chr as string.
    """
    ...

  def combining(self, chr: str, /) -> int:
    """
    Returns the canonical combining class assigned to the character chr as integer.
    """
    ...

  def decimal(self, chr: str, /) -> int:
    """
    Converts a Unicode character into its equivalent decimal value.
    """
    ...

  def decimal(self, chr: str, default: _T, /) -> int | _T:
    """
    Converts a Unicode character into its equivalent decimal value.
    """
    ...

  def decomposition(self, chr: str, /) -> str:
    """
    Returns the character decomposition mapping assigned to the character chr as string.
    """
    ...

  def digit(self, chr: str, /) -> int:
    """
    Converts a Unicode character into its equivalent digit value.
    """
    ...

  def digit(self, chr: str, default: _T, /) -> int | _T:
    """
    Converts a Unicode character into its equivalent digit value.
    """
    ...

  def east_asian_width(self, chr: str, /) -> _EastAsianWidth:
    """
    Returns the east asian width assigned to the character chr as string.
    """
    ...

  def is_normalized(self, form: _NormalizationForm, unistr: str, /) -> bool:
    """
    Return whether the Unicode string unistr is in the normal form 'form'.
    """
    ...

  def lookup(self, name: str | ReadOnlyBuffer, /) -> str:
    """
    Look up character by name.
    """
    ...

  def mirrored(self, chr: str, /) -> int:
    """
    Returns the mirrored property assigned to the character chr as integer.
    """
    ...

  def name(self, chr: str, /) -> str:
    """
    Returns the name assigned to the character chr as a string.
    """
    ...

  def name(self, chr: str, default: _T, /) -> str | _T:
    """
    Returns the name assigned to the character chr as a string.
    """
    ...

  def normalize(self, form: _NormalizationForm, unistr: str, /) -> str:
    """
    Return the normal form 'form' for the Unicode string unistr.
    """
    ...

  def numeric(self, chr: str, /) -> float:
    """
    Converts a Unicode character into its equivalent numeric value.
    """
    ...

  def numeric(self, chr: str, default: _T, /) -> float | _T:
    """
    Converts a Unicode character into its equivalent numeric value.
    """
    ...
