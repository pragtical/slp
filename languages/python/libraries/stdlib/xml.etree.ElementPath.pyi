"""
Import `xml.etree.ElementPath` for element path support. Its public interface includes `xpath_tokenizer`, `get_parent_map`, `prepare_child` and `prepare_star`.
"""

xpath_tokenizer_re: Pattern[str]
"""
Access `xml.etree.ElementPath.xpath_tokenizer_re` as a `Pattern[str]` value after importing `xml.etree.ElementPath`.
"""

def xpath_tokenizer(pattern: str, namespaces: dict[str, str] | None=None) -> Generator[_Token]:
  """
  Xpath tokenizer for `ElementPath`. For a `ElementPath` instance, call `obj.xpath_tokenizer(pattern, namespaces)`.
  """
  ...

def get_parent_map(context: _SelectorContext) -> dict[Element, Element]:
  """
  Read parent map from `ElementPath`.
  """
  ...

def prepare_child(next: _Next, token: _Token) -> _Callback:
  """
  Prepare child for `ElementPath`. For a `ElementPath` instance, call `obj.prepare_child(next, token)`.
  """
  ...

def prepare_star(next: _Next, token: _Token) -> _Callback:
  """
  Prepare star for `ElementPath`. For a `ElementPath` instance, call `obj.prepare_star(next, token)`.
  """
  ...

def prepare_self(next: _Next, token: _Token) -> _Callback:
  """
  Prepare self for `ElementPath`. For a `ElementPath` instance, call `obj.prepare_self(next, token)`.
  """
  ...

def prepare_descendant(next: _Next, token: _Token) -> _Callback | None:
  """
  Prepare descendant for `ElementPath`. For a `ElementPath` instance, call `obj.prepare_descendant(next, token)`.
  """
  ...

def prepare_parent(next: _Next, token: _Token) -> _Callback:
  """
  Prepare parent for `ElementPath`. For a `ElementPath` instance, call `obj.prepare_parent(next, token)`.
  """
  ...

def prepare_predicate(next: _Next, token: _Token) -> _Callback | None:
  """
  Prepare predicate for `ElementPath`. For a `ElementPath` instance, call `obj.prepare_predicate(next, token)`.
  """
  ...

ops: dict[str, Callable[[_Next, _Token], _Callback | None]]
"""
Access `xml.etree.ElementPath.ops` as a `dict[str, Callable[[_Next, _Token], _Callback | None]]` value after importing `xml.etree.ElementPath`.
"""

def iterfind(elem: Element[Any], path: Literal[''], namespaces: dict[str, str] | None=None) -> None:
  """
  Find all matching subelements by tag name or path.
  """
  ...

def iterfind(elem: Element[Any], path: str, namespaces: dict[str, str] | None=None) -> Generator[Element]:
  """
  Find all matching subelements by tag name or path.
  """
  ...

def find(elem: Element[Any], path: str, namespaces: dict[str, str] | None=None) -> Element | None:
  """
  Find first matching element by tag name or path.
  """
  ...

def findall(elem: Element[Any], path: str, namespaces: dict[str, str] | None=None) -> list[Element]:
  """
  Find all matching subelements by tag name or path.
  """
  ...

def findtext(elem: Element[Any], path: str, default: None=None, namespaces: dict[str, str] | None=None) -> str | None:
  """
  Find text for first matching element by tag name or path.
  """
  ...

def findtext(elem: Element[Any], path: str, default: _T, namespaces: dict[str, str] | None=None) -> _T | str:
  """
  Find text for first matching element by tag name or path.
  """
  ...
