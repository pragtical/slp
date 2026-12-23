"""
Import `xml.etree.cElementTree` to access `VERSION`, `ParseError`, `iselement`, `canonicalize`.
"""

VERSION: str
"""
Reference `xml.etree.cElementTree.VERSION` by name instead of assuming a particular numeric value. Check availability with `hasattr(xml.etree.cElementTree, 'VERSION')` on other platforms.
"""

class ParseError(SyntaxError):
  """
  Use `xml.etree.cElementTree.ParseError` in annotations or in `isinstance(value, xml.etree.cElementTree.ParseError)` for runtime classes. Base types: `SyntaxError`.
  """

  code: int
  """
  Read `value.code` on a `ParseError` instance. The annotated type is `int`.
  """

  position: tuple[int, int]
  """
  Read `value.position` on a `ParseError` instance. The annotated type is `tuple[int, int]`.
  """

def iselement(element: object) -> TypeGuard[Element]:
  """
  Call `xml.etree.cElementTree.iselement(element)`. The annotated result is `TypeGuard[Element]`.
  """
  ...

def canonicalize(xml_data: str | ReadableBuffer | None=None, *, out: None=None, from_file: _FileRead | None=None, with_comments: bool=False, strip_text: bool=False, rewrite_prefixes: bool=False, qname_aware_tags: Iterable[str] | None=None, qname_aware_attrs: Iterable[str] | None=None, exclude_attrs: Iterable[str] | None=None, exclude_tags: Iterable[str] | None=None) -> str:
  """
  Call `xml.etree.cElementTree.canonicalize(xml_data, out, from_file, with_comments, strip_text, rewrite_prefixes, qname_aware_tags, qname_aware_attrs, exclude_attrs, exclude_tags)`. The annotated result is `str`.
  """
  ...

def canonicalize(xml_data: str | ReadableBuffer | None=None, *, out: SupportsWrite[str], from_file: _FileRead | None=None, with_comments: bool=False, strip_text: bool=False, rewrite_prefixes: bool=False, qname_aware_tags: Iterable[str] | None=None, qname_aware_attrs: Iterable[str] | None=None, exclude_attrs: Iterable[str] | None=None, exclude_tags: Iterable[str] | None=None) -> None:
  """
  Call `xml.etree.cElementTree.canonicalize(xml_data, out, from_file, with_comments, strip_text, rewrite_prefixes, qname_aware_tags, qname_aware_attrs, exclude_attrs, exclude_tags)`. The operation returns no value.
  """
  ...

class Element:
  """
  Use `xml.etree.cElementTree.Element` in annotations or in `isinstance(value, xml.etree.cElementTree.Element)` for runtime classes.
  """

  tag: _Tag
  """
  Read `value.tag` on a `Element` instance. The annotated type is `_Tag`.
  """

  attrib: dict[str, str]
  """
  Read `value.attrib` on a `Element` instance. The annotated type is `dict[str, str]`.
  """

  text: str | None
  """
  Read `value.text` on a `Element` instance. Handle `None` before using the value.
  """

  tail: str | None
  """
  Read `value.tail` on a `Element` instance. Handle `None` before using the value.
  """

  def append(self, subelement: Element[Any], /) -> None:
    """
    Call `obj.append(subelement)` on a `Element` instance. The operation returns no value.
    """
    ...

  def clear(self) -> None:
    """
    Call `obj.clear()` on a `Element` instance. The operation returns no value.
    """
    ...

  def extend(self, elements: Iterable[Element[Any]], /) -> None:
    """
    Call `obj.extend(elements)` on a `Element` instance. The operation returns no value.
    """
    ...

  def find(self, path: str, namespaces: dict[str, str] | None=None) -> Element | None:
    """
    Call `obj.find(path, namespaces)` on a `Element` instance. Check for `None` before using the result.
    """
    ...

  def findall(self, path: str, namespaces: dict[str, str] | None=None) -> list[Element]:
    """
    Call `obj.findall(path, namespaces)` on a `Element` instance. The annotated result is `list[Element]`.
    """
    ...

  def findtext(self, path: str, default: None=None, namespaces: dict[str, str] | None=None) -> str | None:
    """
    Call `obj.findtext(path, default, namespaces)` on a `Element` instance. Check for `None` before using the result.
    """
    ...

  def findtext(self, path: str, default: _T, namespaces: dict[str, str] | None=None) -> _T | str:
    """
    Call `obj.findtext(path, default, namespaces)` on a `Element` instance. The annotated result is `_T | str`.
    """
    ...

  def get(self, key: str, default: None=None) -> str | None:
    """
    Call `obj.get(key, default)` on a `Element` instance. Check for `None` before using the result.
    """
    ...

  def get(self, key: str, default: _T) -> str | _T:
    """
    Call `obj.get(key, default)` on a `Element` instance. The annotated result is `str | _T`.
    """
    ...

  def insert(self, index: int, subelement: Element[Any], /) -> None:
    """
    Call `obj.insert(index, subelement)` on a `Element` instance. The operation returns no value.
    """
    ...

  def items(self) -> ItemsView[str, str]:
    """
    Call `obj.items()` on a `Element` instance. The annotated result is `ItemsView[str, str]`.
    """
    ...

  def iter(self, tag: str | None=None) -> Generator[Element]:
    """
    Call `obj.iter(tag)` on a `Element` instance. The annotated result is `Generator[Element]`.
    """
    ...

  def iterfind(self, path: Literal[''], namespaces: dict[str, str] | None=None) -> None:
    """
    Call `obj.iterfind(path, namespaces)` on a `Element` instance. The operation returns no value.
    """
    ...

  def iterfind(self, path: str, namespaces: dict[str, str] | None=None) -> Generator[Element]:
    """
    Call `obj.iterfind(path, namespaces)` on a `Element` instance. The annotated result is `Generator[Element]`.
    """
    ...

  def itertext(self) -> Generator[str]:
    """
    Call `obj.itertext()` on a `Element` instance. The annotated result is `Generator[str]`.
    """
    ...

  def keys(self) -> dict_keys[str, str]:
    """
    Call `obj.keys()` on a `Element` instance. The annotated result is `dict_keys[str, str]`.
    """
    ...

  def makeelement(self, tag: _OtherTag, attrib: dict[str, str], /) -> Element[_OtherTag]:
    """
    Call `obj.makeelement(tag, attrib)` on a `Element` instance. The annotated result is `Element[_OtherTag]`.
    """
    ...

  def remove(self, subelement: Element[Any], /) -> None:
    """
    Call `obj.remove(subelement)` on a `Element` instance. The operation returns no value.
    """
    ...

  def set(self, key: str, value: str, /) -> None:
    """
    Call `obj.set(key, value)` on a `Element` instance. The operation returns no value.
    """
    ...

def SubElement(parent: Element[Any], tag: str, attrib: dict[str, str]=..., **extra: str) -> Element:
  """
  Call `xml.etree.cElementTree.SubElement(parent, tag, attrib)`. The annotated result is `Element`.
  """
  ...

def Comment(text: str | None=None) -> Element[_ElementCallable]:
  """
  Call `xml.etree.cElementTree.Comment(text)`. The annotated result is `Element[_ElementCallable]`.
  """
  ...

def ProcessingInstruction(target: str, text: str | None=None) -> Element[_ElementCallable]:
  """
  Call `xml.etree.cElementTree.ProcessingInstruction(target, text)`. The annotated result is `Element[_ElementCallable]`.
  """
  ...

PI: ProcessingInstruction
"""
Declared as `PI = ProcessingInstruction`. Use the symbolic name because values can differ between platforms or releases.
"""

class QName:
  """
  Use `xml.etree.cElementTree.QName` in annotations or in `isinstance(value, xml.etree.cElementTree.QName)` for runtime classes.
  """

  text: str
  """
  Read `value.text` on a `QName` instance. The annotated type is `str`.
  """

class ElementTree:
  """
  Use `xml.etree.cElementTree.ElementTree` in annotations or in `isinstance(value, xml.etree.cElementTree.ElementTree)` for runtime classes.
  """

  def getroot(self) -> _Root:
    """
    Call `obj.getroot()` on a `ElementTree` instance. The annotated result is `_Root`.
    """
    ...

  def parse(self, source: _FileRead, parser: XMLParser | None=None) -> Element:
    """
    Call `obj.parse(source, parser)` on a `ElementTree` instance. The annotated result is `Element`.
    """
    ...

  def iter(self, tag: str | None=None) -> Generator[Element]:
    """
    Call `obj.iter(tag)` on a `ElementTree` instance. The annotated result is `Generator[Element]`.
    """
    ...

  def find(self, path: str, namespaces: dict[str, str] | None=None) -> Element | None:
    """
    Call `obj.find(path, namespaces)` on a `ElementTree` instance. Check for `None` before using the result.
    """
    ...

  def findtext(self, path: str, default: None=None, namespaces: dict[str, str] | None=None) -> str | None:
    """
    Call `obj.findtext(path, default, namespaces)` on a `ElementTree` instance. Check for `None` before using the result.
    """
    ...

  def findtext(self, path: str, default: _T, namespaces: dict[str, str] | None=None) -> _T | str:
    """
    Call `obj.findtext(path, default, namespaces)` on a `ElementTree` instance. The annotated result is `_T | str`.
    """
    ...

  def findall(self, path: str, namespaces: dict[str, str] | None=None) -> list[Element]:
    """
    Call `obj.findall(path, namespaces)` on a `ElementTree` instance. The annotated result is `list[Element]`.
    """
    ...

  def iterfind(self, path: Literal[''], namespaces: dict[str, str] | None=None) -> None:
    """
    Call `obj.iterfind(path, namespaces)` on a `ElementTree` instance. The operation returns no value.
    """
    ...

  def iterfind(self, path: str, namespaces: dict[str, str] | None=None) -> Generator[Element]:
    """
    Call `obj.iterfind(path, namespaces)` on a `ElementTree` instance. The annotated result is `Generator[Element]`.
    """
    ...

  def write(self, file_or_filename: _FileWrite, encoding: str | None=None, xml_declaration: bool | None=None, default_namespace: str | None=None, method: Literal['xml', 'html', 'text', 'c14n'] | None=None, *, short_empty_elements: bool=True) -> None:
    """
    Call `obj.write(file_or_filename, encoding, xml_declaration, default_namespace, method, short_empty_elements)` on a `ElementTree` instance. The operation returns no value.
    """
    ...

  def write_c14n(self, file: _FileWriteC14N) -> None:
    """
    Call `obj.write_c14n(file)` on a `ElementTree` instance. The operation returns no value.
    """
    ...

HTML_EMPTY: set[str]
"""
Reference `xml.etree.cElementTree.HTML_EMPTY` by name instead of assuming a particular numeric value. Check availability with `hasattr(xml.etree.cElementTree, 'HTML_EMPTY')` on other platforms.
"""

def register_namespace(prefix: str, uri: str) -> None:
  """
  Call `xml.etree.cElementTree.register_namespace(prefix, uri)`. The operation returns no value.
  """
  ...

def tostring(element: Element[Any], encoding: None=None, method: Literal['xml', 'html', 'text', 'c14n'] | None=None, *, xml_declaration: bool | None=None, default_namespace: str | None=None, short_empty_elements: bool=True) -> bytes:
  """
  Call `xml.etree.cElementTree.tostring(element, encoding, method, xml_declaration, default_namespace, short_empty_elements)`. The annotated result is `bytes`.
  """
  ...

def tostring(element: Element[Any], encoding: Literal['unicode'], method: Literal['xml', 'html', 'text', 'c14n'] | None=None, *, xml_declaration: bool | None=None, default_namespace: str | None=None, short_empty_elements: bool=True) -> str:
  """
  Call `xml.etree.cElementTree.tostring(element, encoding, method, xml_declaration, default_namespace, short_empty_elements)`. The annotated result is `str`.
  """
  ...

def tostring(element: Element[Any], encoding: str, method: Literal['xml', 'html', 'text', 'c14n'] | None=None, *, xml_declaration: bool | None=None, default_namespace: str | None=None, short_empty_elements: bool=True) -> Any:
  """
  Call `xml.etree.cElementTree.tostring(element, encoding, method, xml_declaration, default_namespace, short_empty_elements)`. The annotated result is `Any`.
  """
  ...

def tostringlist(element: Element[Any], encoding: None=None, method: Literal['xml', 'html', 'text', 'c14n'] | None=None, *, xml_declaration: bool | None=None, default_namespace: str | None=None, short_empty_elements: bool=True) -> list[bytes]:
  """
  Call `xml.etree.cElementTree.tostringlist(element, encoding, method, xml_declaration, default_namespace, short_empty_elements)`. The annotated result is `list[bytes]`.
  """
  ...

def tostringlist(element: Element[Any], encoding: Literal['unicode'], method: Literal['xml', 'html', 'text', 'c14n'] | None=None, *, xml_declaration: bool | None=None, default_namespace: str | None=None, short_empty_elements: bool=True) -> list[str]:
  """
  Call `xml.etree.cElementTree.tostringlist(element, encoding, method, xml_declaration, default_namespace, short_empty_elements)`. The annotated result is `list[str]`.
  """
  ...

def tostringlist(element: Element[Any], encoding: str, method: Literal['xml', 'html', 'text', 'c14n'] | None=None, *, xml_declaration: bool | None=None, default_namespace: str | None=None, short_empty_elements: bool=True) -> list[Any]:
  """
  Call `xml.etree.cElementTree.tostringlist(element, encoding, method, xml_declaration, default_namespace, short_empty_elements)`. The annotated result is `list[Any]`.
  """
  ...

def dump(elem: Element[Any] | ElementTree[Any]) -> None:
  """
  Call `xml.etree.cElementTree.dump(elem)`. The operation returns no value.
  """
  ...

def indent(tree: Element[Any] | ElementTree[Any], space: str='  ', level: int=0) -> None:
  """
  Call `xml.etree.cElementTree.indent(tree, space, level)`. The operation returns no value.
  """
  ...

def parse(source: _FileRead, parser: XMLParser[Any] | None=None) -> ElementTree[Element]:
  """
  Call `xml.etree.cElementTree.parse(source, parser)`. The annotated result is `ElementTree[Element]`.
  """
  ...

def iterparse(source: _FileRead, events: Iterable[_EventType]) -> _IterParseIterator[Any]:
  """
  Call `xml.etree.cElementTree.iterparse(source, events)`. The annotated result is `_IterParseIterator[Any]`.
  """
  ...

def iterparse(source: _FileRead, events: None=None) -> _IterParseIterator[Element[str]]:
  """
  Call `xml.etree.cElementTree.iterparse(source, events)`. The annotated result is `_IterParseIterator[Element[str]]`.
  """
  ...

def iterparse(source: _FileRead, events: Iterable[_EventType], parser: XMLParser | None=None) -> _IterParseIterator[Any]:
  """
  Call `xml.etree.cElementTree.iterparse(source, events, parser)`. The annotated result is `_IterParseIterator[Any]`.
  """
  ...

class XMLPullParser:
  """
  Use `xml.etree.cElementTree.XMLPullParser` in annotations or in `isinstance(value, xml.etree.cElementTree.XMLPullParser)` for runtime classes.
  """

  def feed(self, data: str | ReadableBuffer) -> None:
    """
    Call `obj.feed(data)` on a `XMLPullParser` instance. The operation returns no value.
    """
    ...

  def close(self) -> None:
    """
    Call `obj.close()` on a `XMLPullParser` instance. The operation returns no value.
    """
    ...

  def read_events(self) -> Iterator[_EventQueue | tuple[_EventType, _EventT_co]]:
    """
    Call `obj.read_events()` on a `XMLPullParser` instance. The annotated result is `Iterator[_EventQueue | tuple[_EventType, _EventT_co]]`.
    """
    ...

  def flush(self) -> None:
    """
    Call `obj.flush()` on a `XMLPullParser` instance. The operation returns no value.
    """
    ...

def XML(text: str | ReadableBuffer, parser: XMLParser | None=None) -> Element:
  """
  Call `xml.etree.cElementTree.XML(text, parser)`. The annotated result is `Element`.
  """
  ...

def XMLID(text: str | ReadableBuffer, parser: XMLParser | None=None) -> tuple[Element, dict[str, Element]]:
  """
  Call `xml.etree.cElementTree.XMLID(text, parser)`. The annotated result is `tuple[Element, dict[str, Element]]`.
  """
  ...

fromstring: XML
"""
Declared as `fromstring = XML`.
"""

def fromstringlist(sequence: Sequence[str | ReadableBuffer], parser: XMLParser | None=None) -> Element:
  """
  Call `xml.etree.cElementTree.fromstringlist(sequence, parser)`. The annotated result is `Element`.
  """
  ...

class TreeBuilder:
  """
  Use `xml.etree.cElementTree.TreeBuilder` in annotations or in `isinstance(value, xml.etree.cElementTree.TreeBuilder)` for runtime classes.
  """

  insert_comments: bool
  """
  Read `value.insert_comments` on a `TreeBuilder` instance. The annotated type is `bool`.
  """

  insert_pis: bool
  """
  Read `value.insert_pis` on a `TreeBuilder` instance. The annotated type is `bool`.
  """

  def close(self) -> Element:
    """
    Call `obj.close()` on a `TreeBuilder` instance. The annotated result is `Element`.
    """
    ...

  def data(self, data: str, /) -> None:
    """
    Call `obj.data(data)` on a `TreeBuilder` instance. The operation returns no value.
    """
    ...

  def start(self, tag: Any, attrs: dict[Any, Any], /) -> Element:
    """
    Call `obj.start(tag, attrs)` on a `TreeBuilder` instance. The annotated result is `Element`.
    """
    ...

  def end(self, tag: str, /) -> Element:
    """
    Call `obj.end(tag)` on a `TreeBuilder` instance. The annotated result is `Element`.
    """
    ...

  def comment(self, text: str | None, /) -> Element[Any]:
    """
    Call `obj.comment(text)` on a `TreeBuilder` instance. The annotated result is `Element[Any]`.
    """
    ...

  def pi(self, target: str, text: str | None=None, /) -> Element[Any]:
    """
    Call `obj.pi(target, text)` on a `TreeBuilder` instance. The annotated result is `Element[Any]`.
    """
    ...

class C14NWriterTarget:
  """
  Use `xml.etree.cElementTree.C14NWriterTarget` in annotations or in `isinstance(value, xml.etree.cElementTree.C14NWriterTarget)` for runtime classes.
  """

  def data(self, data: str) -> None:
    """
    Call `obj.data(data)` on a `C14NWriterTarget` instance. The operation returns no value.
    """
    ...

  def start_ns(self, prefix: str, uri: str) -> None:
    """
    Call `obj.start_ns(prefix, uri)` on a `C14NWriterTarget` instance. The operation returns no value.
    """
    ...

  def start(self, tag: str, attrs: Mapping[str, str]) -> None:
    """
    Call `obj.start(tag, attrs)` on a `C14NWriterTarget` instance. The operation returns no value.
    """
    ...

  def end(self, tag: str) -> None:
    """
    Call `obj.end(tag)` on a `C14NWriterTarget` instance. The operation returns no value.
    """
    ...

  def comment(self, text: str) -> None:
    """
    Call `obj.comment(text)` on a `C14NWriterTarget` instance. The operation returns no value.
    """
    ...

  def pi(self, target: str, data: str) -> None:
    """
    Call `obj.pi(target, data)` on a `C14NWriterTarget` instance. The operation returns no value.
    """
    ...

class XMLParser:
  """
  Use `xml.etree.cElementTree.XMLParser` in annotations or in `isinstance(value, xml.etree.cElementTree.XMLParser)` for runtime classes.
  """

  parser: XMLParserType
  """
  Read `value.parser` on a `XMLParser` instance. The annotated type is `XMLParserType`.
  """

  target: _Target
  """
  Read `value.target` on a `XMLParser` instance. The annotated type is `_Target`.
  """

  entity: dict[str, str]
  """
  Read `value.entity` on a `XMLParser` instance. The annotated type is `dict[str, str]`.
  """

  version: str
  """
  Read `value.version` on a `XMLParser` instance. The annotated type is `str`.
  """

  def close(self) -> _E:
    """
    Call `obj.close()` on a `XMLParser` instance. The annotated result is `_E`.
    """
    ...

  def feed(self, data: str | ReadableBuffer, /) -> None:
    """
    Call `obj.feed(data)` on a `XMLParser` instance. The operation returns no value.
    """
    ...

  def flush(self) -> None:
    """
    Call `obj.flush()` on a `XMLParser` instance. The operation returns no value.
    """
    ...
