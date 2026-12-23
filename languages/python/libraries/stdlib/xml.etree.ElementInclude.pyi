"""
Import `xml.etree.ElementInclude` for element include support. Its public interface includes `FatalIncludeError`, `default_loader`, `include` and `LimitedRecursiveIncludeError`.
"""

XINCLUDE: str
"""
Declared as `XINCLUDE = '{http://www.w3.org/2001/XInclude}'`. Use the symbolic name because values can differ between platforms or releases.
"""

XINCLUDE_INCLUDE: str
"""
Declared as `XINCLUDE_INCLUDE = '{http://www.w3.org/2001/XInclude}include'`. Use the symbolic name because values can differ between platforms or releases.
"""

XINCLUDE_FALLBACK: str
"""
Declared as `XINCLUDE_FALLBACK = '{http://www.w3.org/2001/XInclude}fallback'`. Use the symbolic name because values can differ between platforms or releases.
"""

DEFAULT_MAX_INCLUSION_DEPTH: int
"""
Declared as `DEFAULT_MAX_INCLUSION_DEPTH = 6`. Use the symbolic name because values can differ between platforms or releases.
"""

class FatalIncludeError(SyntaxError):
  """
  Invalid syntax.
  """

def default_loader(href: FileDescriptorOrPath, parse: Literal['xml'], encoding: str | None=None) -> Element:
  """
  Default loader. This default loader reads an included resource from disk. *href* is a URL.  *parse* is for parse mode either "xml" or "text". *encoding* is an optional text encoding.  If not given, encoding is `utf-8`. Returns the expanded resource. If the parse mode is `"xml"`, this is an `xml.etree.ElementTree.Element` instance. If the parse mode is `"text"`, this is a string. If the loader fails, it can return `None` or raise an exception.
  """
  ...

def default_loader(href: FileDescriptorOrPath, parse: Literal['text'], encoding: str | None=None) -> str:
  """
  Default loader. This default loader reads an included resource from disk. *href* is a URL.  *parse* is for parse mode either "xml" or "text". *encoding* is an optional text encoding.  If not given, encoding is `utf-8`. Returns the expanded resource. If the parse mode is `"xml"`, this is an `xml.etree.ElementTree.Element` instance. If the parse mode is `"text"`, this is a string. If the loader fails, it can return `None` or raise an exception.
  """
  ...

def include(elem: Element, loader: _Loader | None=None, base_url: str | None=None, max_depth: int | None=6) -> None:
  """
  This function expands XInclude directives in-place in tree pointed by *elem*. *elem* is either the root `xml.etree.ElementTree.Element` or an
  """
  ...

class LimitedRecursiveIncludeError(FatalIncludeError):
  """
  Invalid syntax.
  """
