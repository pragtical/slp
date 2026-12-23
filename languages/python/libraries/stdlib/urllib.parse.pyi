"""
Parse (absolute and relative) URLs.
"""

uses_relative: list[str]
"""
Access `urllib.parse.uses_relative` as a `list[str]` value after importing `urllib.parse`.
"""

uses_netloc: list[str]
"""
Access `urllib.parse.uses_netloc` as a `list[str]` value after importing `urllib.parse`.
"""

uses_params: list[str]
"""
Access `urllib.parse.uses_params` as a `list[str]` value after importing `urllib.parse`.
"""

non_hierarchical: list[str]
"""
Access `urllib.parse.non_hierarchical` as a `list[str]` value after importing `urllib.parse`.
"""

uses_query: list[str]
"""
Access `urllib.parse.uses_query` as a `list[str]` value after importing `urllib.parse`.
"""

uses_fragment: list[str]
"""
Access `urllib.parse.uses_fragment` as a `list[str]` value after importing `urllib.parse`.
"""

scheme_chars: str
"""
Access `urllib.parse.scheme_chars` as a `str` value after importing `urllib.parse`.
"""

MAX_CACHE_SIZE: int
"""
Reference `urllib.parse.MAX_CACHE_SIZE` by name instead of assuming a particular numeric value. Check availability with `hasattr(urllib.parse, 'MAX_CACHE_SIZE')` on other platforms.
"""

class DefragResult:
  """
  Concrete class for `urldefrag` results containing `str` data. The `encode` method returns a `DefragResultBytes` instance.
  """

  def encode(self, encoding: str='ascii', errors: str='strict') -> _ResultMixinBytes:
    """
    Call `obj.encode(encoding, errors)` on a `DefragResult` instance. The annotated result is `_ResultMixinBytes`.
    """
    ...

class SplitResult:
  """
  Concrete class for `urlsplit` results containing `str` data. The `encode` method returns a `SplitResultBytes` instance.
  """

class ParseResult:
  """
  Concrete class for `urlparse` results containing `str` data. The `encode` method returns a `ParseResultBytes` instance.
  """

class DefragResultBytes:
  """
  Concrete class for `urldefrag` results containing `bytes` data. The `decode` method returns a `DefragResult` instance.
  """

  def decode(self, encoding: str='ascii', errors: str='strict') -> _ResultMixinStr:
    """
    Call `obj.decode(encoding, errors)` on a `DefragResultBytes` instance. The annotated result is `_ResultMixinStr`.
    """
    ...

class SplitResultBytes:
  """
  Concrete class for `urlsplit` results containing `bytes` data. The `decode` method returns a `SplitResult` instance.
  """

class ParseResultBytes:
  """
  Concrete class for `urlparse` results containing `bytes` data. The `decode` method returns a `ParseResult` instance.
  """

class DefragResult:
  """
  Concrete class for `urldefrag` results containing `str` data. The `encode` method returns a `DefragResultBytes` instance.
  """

  def geturl(self) -> str:
    """
    Return the re-combined version of the original URL as a string. This may differ from the original URL in that the scheme may be normalized to lower case and empty components may be dropped. Specifically, empty parameters, queries, and fragment identifiers will be removed.
    """
    ...

  def encode(self, encoding: str='ascii', errors: str='strict') -> _ResultMixinBytes:
    """
    Call `obj.encode(encoding, errors)` on a `DefragResult` instance. The annotated result is `_ResultMixinBytes`.
    """
    ...

class SplitResult:
  """
  Concrete class for `urlsplit` results containing `str` data. The `encode` method returns a `SplitResultBytes` instance.
  """

  def geturl(self) -> str:
    """
    Return the re-combined version of the original URL as a string. This may differ from the original URL in that the scheme may be normalized to lower case and empty components may be dropped. Specifically, empty parameters, queries, and fragment identifiers will be removed.
    """
    ...

class ParseResult:
  """
  Concrete class for `urlparse` results containing `str` data. The `encode` method returns a `ParseResultBytes` instance.
  """

  def geturl(self) -> str:
    """
    Returns `urlunparse(self)`.
    """
    ...

class DefragResultBytes:
  """
  Concrete class for `urldefrag` results containing `bytes` data. The `decode` method returns a `DefragResult` instance.
  """

  def geturl(self) -> bytes:
    """
    Return the re-combined version of the original URL as a string. This may differ from the original URL in that the scheme may be normalized to lower case and empty components may be dropped. Specifically, empty parameters, queries, and fragment identifiers will be removed.
    """
    ...

  def decode(self, encoding: str='ascii', errors: str='strict') -> _ResultMixinStr:
    """
    Call `obj.decode(encoding, errors)` on a `DefragResultBytes` instance. The annotated result is `_ResultMixinStr`.
    """
    ...

class SplitResultBytes:
  """
  Concrete class for `urlsplit` results containing `bytes` data. The `decode` method returns a `SplitResult` instance.
  """

  def geturl(self) -> bytes:
    """
    Returns `urlunsplit(self)`.
    """
    ...

class ParseResultBytes:
  """
  Concrete class for `urlparse` results containing `bytes` data. The `decode` method returns a `ParseResult` instance.
  """

  def geturl(self) -> bytes:
    """
    Returns `urlunparse(self)`.
    """
    ...

def parse_qs(qs: AnyStr | None, keep_blank_values: bool=False, strict_parsing: bool=False, encoding: str='utf-8', errors: str='replace', max_num_fields: int | None=None, separator: str='&') -> dict[AnyStr, list[AnyStr]]:
  """
  Parse a query given as a string argument.
  """
  ...

def parse_qsl(qs: AnyStr | None, keep_blank_values: bool=False, strict_parsing: bool=False, encoding: str='utf-8', errors: str='replace', max_num_fields: int | None=None, separator: str='&') -> list[tuple[AnyStr, AnyStr]]:
  """
  Parse a query given as a string argument.
  """
  ...

def quote(string: str, safe: str | Iterable[int]='/', encoding: str | None=None, errors: str | None=None) -> str:
  """
  Each part of a URL, e.g. the path info, the query, etc., has a different set of reserved characters that must be quoted. The quote function offers a cautious (not minimal) way to quote a string for most of these parts.
  """
  ...

def quote(string: bytes | bytearray, safe: str | Iterable[int]='/') -> str:
  """
  Each part of a URL, e.g. the path info, the query, etc., has a different set of reserved characters that must be quoted. The quote function offers a cautious (not minimal) way to quote a string for most of these parts.
  """
  ...

def quote_from_bytes(bs: bytes | bytearray, safe: str | Iterable[int]='/') -> str:
  """
  Like `quote`, but accepts a `bytes` object rather than a
  """
  ...

def quote_plus(string: str, safe: str | Iterable[int]='', encoding: str | None=None, errors: str | None=None) -> str:
  """
  Like quote(), but also replace ' ' with '+', as required for quoting HTML form values. Plus signs in the original string are escaped unless they are included in safe. It also does not have safe default to '/'.
  """
  ...

def quote_plus(string: bytes | bytearray, safe: str | Iterable[int]='') -> str:
  """
  Like quote(), but also replace ' ' with '+', as required for quoting HTML form values. Plus signs in the original string are escaped unless they are included in safe. It also does not have safe default to '/'.
  """
  ...

def unquote(string: str | bytes, encoding: str='utf-8', errors: str='replace') -> str:
  """
  Replace %xx escapes by their single-character equivalent. The optional encoding and errors parameters specify how to decode percent-encoded sequences into Unicode characters, as accepted by the bytes.decode() method. By default, percent-encoded sequences are decoded with UTF-8, and invalid sequences are replaced by a placeholder character.
  """
  ...

def unquote_to_bytes(string: str | bytes | bytearray) -> bytes:
  """
  Replace `%{xx}` escapes with their single-octet equivalent, and return a
  """
  ...

def unquote_plus(string: str, encoding: str='utf-8', errors: str='replace') -> str:
  """
  Like unquote(), but also replace plus signs by spaces, as required for unquoting HTML form values.
  """
  ...

def urldefrag(url: str) -> DefragResult:
  """
  Removes any existing fragment from URL.
  """
  ...

def urldefrag(url: bytes | bytearray | None) -> DefragResultBytes:
  """
  Removes any existing fragment from URL.
  """
  ...

def urldefrag(url: str, *, missing_as_none: Literal[True]) -> DefragResult[str | None]:
  """
  Removes any existing fragment from URL.
  """
  ...

def urldefrag(url: str, *, missing_as_none: Literal[False]=False) -> DefragResult[str]:
  """
  Removes any existing fragment from URL.
  """
  ...

def urldefrag(url: bytes | bytearray | None, *, missing_as_none: Literal[True]) -> DefragResultBytes[bytes | None]:
  """
  Removes any existing fragment from URL.
  """
  ...

def urldefrag(url: bytes | bytearray | None, *, missing_as_none: Literal[False]=False) -> DefragResultBytes[bytes]:
  """
  Removes any existing fragment from URL.
  """
  ...

def urldefrag(url: str, *, missing_as_none: bool) -> DefragResult[str | None]:
  """
  Removes any existing fragment from URL.
  """
  ...

def urldefrag(url: bytes | bytearray | None, *, missing_as_none: bool) -> DefragResultBytes[bytes | None]:
  """
  Removes any existing fragment from URL.
  """
  ...

def urlencode(query: _QueryType, doseq: bool=False, safe: str | bytes='', encoding: str | None=None, errors: str | None=None, quote_via: _QuoteVia=...) -> str:
  """
  Encode a dict or sequence of two-element tuples into a URL query string.
  """
  ...

def urljoin(base: AnyStr, url: AnyStr | None, allow_fragments: bool=True) -> AnyStr:
  """
  Join a base URL and a possibly relative URL to form an absolute interpretation of the latter.
  """
  ...

def urlparse(url: str, scheme: str='', allow_fragments: bool=True) -> ParseResult:
  """
  Parse a URL into 6 components: <scheme>://<netloc>/<path>;<params>?<query>#<fragment>
  """
  ...

def urlparse(url: bytes | bytearray | None, scheme: bytes | bytearray | None | Literal['']='', allow_fragments: bool=True) -> ParseResultBytes:
  """
  Parse a URL into 6 components: <scheme>://<netloc>/<path>;<params>?<query>#<fragment>
  """
  ...

def urlparse(url: str, scheme: str='', allow_fragments: bool=True, *, missing_as_none: Literal[True]) -> ParseResult[str | None]:
  """
  Parse a URL into 6 components: <scheme>://<netloc>/<path>;<params>?<query>#<fragment>
  """
  ...

def urlparse(url: str, scheme: str='', allow_fragments: bool=True, *, missing_as_none: Literal[False]=False) -> ParseResult[str]:
  """
  Parse a URL into 6 components: <scheme>://<netloc>/<path>;<params>?<query>#<fragment>
  """
  ...

def urlparse(url: bytes | bytearray | None, scheme: bytes | bytearray | None | Literal['']='', allow_fragments: bool=True, *, missing_as_none: Literal[True]) -> ParseResultBytes[bytes | None]:
  """
  Parse a URL into 6 components: <scheme>://<netloc>/<path>;<params>?<query>#<fragment>
  """
  ...

def urlparse(url: bytes | bytearray | None, scheme: bytes | bytearray | None | Literal['']='', allow_fragments: bool=True, *, missing_as_none: Literal[False]=False) -> ParseResultBytes[bytes]:
  """
  Parse a URL into 6 components: <scheme>://<netloc>/<path>;<params>?<query>#<fragment>
  """
  ...

def urlparse(url: str, scheme: str='', allow_fragments: bool=True, *, missing_as_none: bool) -> ParseResult[str | None]:
  """
  Parse a URL into 6 components: <scheme>://<netloc>/<path>;<params>?<query>#<fragment>
  """
  ...

def urlparse(url: bytes | bytearray | None, scheme: bytes | bytearray | None | Literal['']='', allow_fragments: bool=True, *, missing_as_none: bool) -> ParseResultBytes[bytes | None]:
  """
  Parse a URL into 6 components: <scheme>://<netloc>/<path>;<params>?<query>#<fragment>
  """
  ...

def urlsplit(url: str, scheme: str='', allow_fragments: bool=True) -> SplitResult:
  """
  Parse a URL into 5 components: <scheme>://<netloc>/<path>?<query>#<fragment>
  """
  ...

def urlsplit(url: bytes | None, scheme: bytes | None | Literal['']='', allow_fragments: bool=True) -> SplitResultBytes:
  """
  Parse a URL into 5 components: <scheme>://<netloc>/<path>?<query>#<fragment>
  """
  ...

def urlsplit(url: bytes | bytearray | None, scheme: bytes | bytearray | None | Literal['']='', allow_fragments: bool=True) -> SplitResultBytes:
  """
  Parse a URL into 5 components: <scheme>://<netloc>/<path>?<query>#<fragment>
  """
  ...

def urlsplit(url: str, scheme: str='', allow_fragments: bool=True, *, missing_as_none: Literal[True]) -> SplitResult[str | None]:
  """
  Parse a URL into 5 components: <scheme>://<netloc>/<path>?<query>#<fragment>
  """
  ...

def urlsplit(url: str, scheme: str='', allow_fragments: bool=True, *, missing_as_none: Literal[False]=False) -> SplitResult[str]:
  """
  Parse a URL into 5 components: <scheme>://<netloc>/<path>?<query>#<fragment>
  """
  ...

def urlsplit(url: bytes | None, scheme: bytes | None | Literal['']='', allow_fragments: bool=True, *, missing_as_none: Literal[True]) -> SplitResultBytes[bytes | None]:
  """
  Parse a URL into 5 components: <scheme>://<netloc>/<path>?<query>#<fragment>
  """
  ...

def urlsplit(url: bytes | None, scheme: bytes | None | Literal['']='', allow_fragments: bool=True, *, missing_as_none: Literal[False]=False) -> SplitResultBytes[bytes]:
  """
  Parse a URL into 5 components: <scheme>://<netloc>/<path>?<query>#<fragment>
  """
  ...

def urlsplit(url: str, scheme: str='', allow_fragments: bool=True, *, missing_as_none: bool) -> SplitResult[str | None]:
  """
  Parse a URL into 5 components: <scheme>://<netloc>/<path>?<query>#<fragment>
  """
  ...

def urlsplit(url: bytes | None, scheme: bytes | None | Literal['']='', allow_fragments: bool=True, *, missing_as_none: bool) -> SplitResultBytes[bytes | None]:
  """
  Parse a URL into 5 components: <scheme>://<netloc>/<path>?<query>#<fragment>
  """
  ...

def urlunparse(components: Iterable[None], *, keep_empty: bool=...) -> Literal[b'']:
  """
  Put a parsed URL back together again. This may result in a slightly different, but equivalent URL, if the URL that was parsed originally had redundant delimiters, e.g. a ? with an empty query (the draft states that these are equivalent).
  """
  ...

def urlunparse(components: Iterable[AnyStr | None], *, keep_empty: bool=...) -> AnyStr:
  """
  Put a parsed URL back together again. This may result in a slightly different, but equivalent URL, if the URL that was parsed originally had redundant delimiters, e.g. a ? with an empty query (the draft states that these are equivalent).
  """
  ...

def urlunparse(components: Iterable[None]) -> Literal[b'']:
  """
  Put a parsed URL back together again. This may result in a slightly different, but equivalent URL, if the URL that was parsed originally had redundant delimiters, e.g. a ? with an empty query (the draft states that these are equivalent).
  """
  ...

def urlunparse(components: Iterable[AnyStr | None]) -> AnyStr:
  """
  Put a parsed URL back together again. This may result in a slightly different, but equivalent URL, if the URL that was parsed originally had redundant delimiters, e.g. a ? with an empty query (the draft states that these are equivalent).
  """
  ...

def urlunsplit(components: Iterable[None], *, keep_empty: bool=...) -> Literal[b'']:
  """
  Combine the elements of a tuple as returned by urlsplit() into a complete URL as a string. The data argument can be any five-item iterable. This may result in a slightly different, but equivalent URL, if the URL that was parsed originally had unnecessary delimiters (for example, a ? with an empty query; the RFC states that these are equivalent).
  """
  ...

def urlunsplit(components: Iterable[AnyStr | None], *, keep_empty: bool=...) -> AnyStr:
  """
  Combine the elements of a tuple as returned by urlsplit() into a complete URL as a string. The data argument can be any five-item iterable. This may result in a slightly different, but equivalent URL, if the URL that was parsed originally had unnecessary delimiters (for example, a ? with an empty query; the RFC states that these are equivalent).
  """
  ...

def urlunsplit(components: Iterable[None]) -> Literal[b'']:
  """
  Combine the elements of a tuple as returned by urlsplit() into a complete URL as a string. The data argument can be any five-item iterable. This may result in a slightly different, but equivalent URL, if the URL that was parsed originally had unnecessary delimiters (for example, a ? with an empty query; the RFC states that these are equivalent).
  """
  ...

def urlunsplit(components: Iterable[AnyStr | None]) -> AnyStr:
  """
  Combine the elements of a tuple as returned by urlsplit() into a complete URL as a string. The data argument can be any five-item iterable. This may result in a slightly different, but equivalent URL, if the URL that was parsed originally had unnecessary delimiters (for example, a ? with an empty query; the RFC states that these are equivalent).
  """
  ...

def unwrap(url: str) -> str:
  """
  Transform a string like '<URL:scheme://host/path>' into 'scheme://host/path'.
  """
  ...
