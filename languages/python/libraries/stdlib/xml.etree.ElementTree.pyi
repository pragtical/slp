"""
Lightweight XML support for Python.
"""

VERSION: str
"""
Reference `xml.etree.ElementTree.VERSION` by name instead of assuming a particular numeric value. Check availability with `hasattr(xml.etree.ElementTree, 'VERSION')` on other platforms.
"""

class ParseError(SyntaxError):
  """
  An error when parsing an XML document.
  """

  code: int
  """
  A numeric error code from the expat parser. See the documentation of
  """

  position: tuple[int, int]
  """
  A tuple of *line*, *column* numbers, specifying where the error occurred.
  """

def iselement(element: object) -> TypeGuard[Element]:
  """
  Return True if *element* appears to be an Element.
  """
  ...

def canonicalize(xml_data: str | ReadableBuffer | None=None, *, out: None=None, from_file: _FileRead | None=None, with_comments: bool=False, strip_text: bool=False, rewrite_prefixes: bool=False, qname_aware_tags: Iterable[str] | None=None, qname_aware_attrs: Iterable[str] | None=None, exclude_attrs: Iterable[str] | None=None, exclude_tags: Iterable[str] | None=None) -> str:
  """
  Convert XML to its C14N 2.0 serialised form.
  """
  ...

def canonicalize(xml_data: str | ReadableBuffer | None=None, *, out: SupportsWrite[str], from_file: _FileRead | None=None, with_comments: bool=False, strip_text: bool=False, rewrite_prefixes: bool=False, qname_aware_tags: Iterable[str] | None=None, qname_aware_attrs: Iterable[str] | None=None, exclude_attrs: Iterable[str] | None=None, exclude_tags: Iterable[str] | None=None) -> None:
  """
  Convert XML to its C14N 2.0 serialised form.
  """
  ...

class Element:
  """
  An XML element.
  """

  tag: _Tag
  """
  A string identifying what kind of data this element represents (the element type, in other words).
  """

  attrib: dict[str, str]
  """
  A dictionary containing the element's attributes.  Note that while the *attrib* value is always a real mutable Python dictionary, an ElementTree implementation may choose to use another internal representation, and create the dictionary only if someone asks for it.  To take advantage of such implementations, use the dictionary methods below whenever possible.
  """

  text: str | None
  """
  These attributes can be used to hold additional data associated with the element.  Their values are usually strings but may be any application-specific object.  If the element is created from an XML file, the *text* attribute holds either the text between the element's start tag and its first child or end tag, or `None`, and the *tail* attribute holds either the text between the element's end tag and the next tag, or `None`.  For the XML data
  """

  tail: str | None
  """
  Read `value.tail` on a `Element` instance. Handle `None` before using the value.
  """

  def append(self, subelement: Element[Any], /) -> None:
    """
    Add *subelement* to the end of this element.
    """
    ...

  def clear(self) -> None:
    """
    Reset element.
    """
    ...

  def extend(self, elements: Iterable[Element[Any]], /) -> None:
    """
    Append subelements from a sequence.
    """
    ...

  def find(self, path: str, namespaces: dict[str, str] | None=None) -> Element | None:
    """
    Find first matching element by tag name or path.
    """
    ...

  def findall(self, path: str, namespaces: dict[str, str] | None=None) -> list[Element]:
    """
    Find all matching subelements by tag name or path.
    """
    ...

  def findtext(self, path: str, default: None=None, namespaces: dict[str, str] | None=None) -> str | None:
    """
    Find text for first matching element by tag name or path.
    """
    ...

  def findtext(self, path: str, default: _T, namespaces: dict[str, str] | None=None) -> _T | str:
    """
    Find text for first matching element by tag name or path.
    """
    ...

  def get(self, key: str, default: None=None) -> str | None:
    """
    Get element attribute.
    """
    ...

  def get(self, key: str, default: _T) -> str | _T:
    """
    Get element attribute.
    """
    ...

  def insert(self, index: int, subelement: Element[Any], /) -> None:
    """
    Insert *subelement* at position *index*.
    """
    ...

  def items(self) -> ItemsView[str, str]:
    """
    Get element attributes as (name, value) pairs.
    """
    ...

  def iter(self, tag: str | None=None) -> Generator[Element]:
    """
    Create tree iterator.
    """
    ...

  def iterfind(self, path: Literal[''], namespaces: dict[str, str] | None=None) -> None:
    """
    Find all matching subelements by tag name or path.
    """
    ...

  def iterfind(self, path: str, namespaces: dict[str, str] | None=None) -> Generator[Element]:
    """
    Find all matching subelements by tag name or path.
    """
    ...

  def itertext(self) -> Generator[str]:
    """
    Create text iterator.
    """
    ...

  def keys(self) -> dict_keys[str, str]:
    """
    Get attribute names.
    """
    ...

  def makeelement(self, tag: _OtherTag, attrib: dict[str, str], /) -> Element[_OtherTag]:
    """
    Create a new element with the same type.
    """
    ...

  def remove(self, subelement: Element[Any], /) -> None:
    """
    Remove matching subelement.
    """
    ...

  def set(self, key: str, value: str, /) -> None:
    """
    Set element attribute.
    """
    ...

def SubElement(parent: Element[Any], tag: str, attrib: dict[str, str]=..., **extra: str) -> Element:
  """
  Subelement factory which creates an element instance, and appends it to an existing parent.
  """
  ...

def Comment(text: str | None=None) -> Element[_ElementCallable]:
  """
  Comment element factory.
  """
  ...

def ProcessingInstruction(target: str, text: str | None=None) -> Element[_ElementCallable]:
  """
  Processing Instruction element factory.
  """
  ...

PI: ProcessingInstruction
"""
Declared as `PI = ProcessingInstruction`. Use the symbolic name because values can differ between platforms or releases.
"""

class QName:
  """
  Qualified name wrapper.
  """

  text: str
  """
  Read `value.text` on a `QName` instance. The annotated type is `str`.
  """

class ElementTree:
  """
  An XML element hierarchy.
  """

  def getroot(self) -> _Root:
    """
    Return root element of this tree.
    """
    ...

  def parse(self, source: _FileRead, parser: XMLParser | None=None) -> Element:
    """
    Load external XML document into element tree.
    """
    ...

  def iter(self, tag: str | None=None) -> Generator[Element]:
    """
    Create and return tree iterator for the root element.
    """
    ...

  def find(self, path: str, namespaces: dict[str, str] | None=None) -> Element | None:
    """
    Find first matching element by tag name or path.
    """
    ...

  def findtext(self, path: str, default: None=None, namespaces: dict[str, str] | None=None) -> str | None:
    """
    Find first matching element by tag name or path.
    """
    ...

  def findtext(self, path: str, default: _T, namespaces: dict[str, str] | None=None) -> _T | str:
    """
    Find first matching element by tag name or path.
    """
    ...

  def findall(self, path: str, namespaces: dict[str, str] | None=None) -> list[Element]:
    """
    Find all matching subelements by tag name or path.
    """
    ...

  def iterfind(self, path: Literal[''], namespaces: dict[str, str] | None=None) -> None:
    """
    Find all matching subelements by tag name or path.
    """
    ...

  def iterfind(self, path: str, namespaces: dict[str, str] | None=None) -> Generator[Element]:
    """
    Find all matching subelements by tag name or path.
    """
    ...

  def write(self, file_or_filename: _FileWrite, encoding: str | None=None, xml_declaration: bool | None=None, default_namespace: str | None=None, method: Literal['xml', 'html', 'text', 'c14n'] | None=None, *, short_empty_elements: bool=True) -> None:
    """
    Write element tree to a file as XML.
    """
    ...

  def write_c14n(self, file: _FileWriteC14N) -> None:
    """
    Returns `self.write(file, method='c14n')`.
    """
    ...

HTML_EMPTY: set[str]
"""
Reference `xml.etree.ElementTree.HTML_EMPTY` by name instead of assuming a particular numeric value. Check availability with `hasattr(xml.etree.ElementTree, 'HTML_EMPTY')` on other platforms.
"""

def register_namespace(prefix: str, uri: str) -> None:
  """
  Register a namespace prefix.
  """
  ...

def tostring(element: Element[Any], encoding: None=None, method: Literal['xml', 'html', 'text', 'c14n'] | None=None, *, xml_declaration: bool | None=None, default_namespace: str | None=None, short_empty_elements: bool=True) -> bytes:
  """
  Generate string representation of XML element.
  """
  ...

def tostring(element: Element[Any], encoding: Literal['unicode'], method: Literal['xml', 'html', 'text', 'c14n'] | None=None, *, xml_declaration: bool | None=None, default_namespace: str | None=None, short_empty_elements: bool=True) -> str:
  """
  Generate string representation of XML element.
  """
  ...

def tostring(element: Element[Any], encoding: str, method: Literal['xml', 'html', 'text', 'c14n'] | None=None, *, xml_declaration: bool | None=None, default_namespace: str | None=None, short_empty_elements: bool=True) -> Any:
  """
  Generate string representation of XML element.
  """
  ...

def tostringlist(element: Element[Any], encoding: None=None, method: Literal['xml', 'html', 'text', 'c14n'] | None=None, *, xml_declaration: bool | None=None, default_namespace: str | None=None, short_empty_elements: bool=True) -> list[bytes]:
  """
  Generates a string representation of an XML element, including all subelements.  *element* is an `Element` instance.  *encoding* [1]_ is the output encoding (default is US-ASCII).  Use `encoding="unicode"` to generate a Unicode string (otherwise, a bytestring is generated).  *method* is either `"xml"`, `"html"` or `"text"` (default is `"xml"`). *xml_declaration*, *default_namespace* and *short_empty_elements* has the same meaning as in `ElementTree.write`.
  """
  ...

def tostringlist(element: Element[Any], encoding: Literal['unicode'], method: Literal['xml', 'html', 'text', 'c14n'] | None=None, *, xml_declaration: bool | None=None, default_namespace: str | None=None, short_empty_elements: bool=True) -> list[str]:
  """
  Generates a string representation of an XML element, including all subelements.  *element* is an `Element` instance.  *encoding* [1]_ is the output encoding (default is US-ASCII).  Use `encoding="unicode"` to generate a Unicode string (otherwise, a bytestring is generated).  *method* is either `"xml"`, `"html"` or `"text"` (default is `"xml"`). *xml_declaration*, *default_namespace* and *short_empty_elements* has the same meaning as in `ElementTree.write`.
  """
  ...

def tostringlist(element: Element[Any], encoding: str, method: Literal['xml', 'html', 'text', 'c14n'] | None=None, *, xml_declaration: bool | None=None, default_namespace: str | None=None, short_empty_elements: bool=True) -> list[Any]:
  """
  Generates a string representation of an XML element, including all subelements.  *element* is an `Element` instance.  *encoding* [1]_ is the output encoding (default is US-ASCII).  Use `encoding="unicode"` to generate a Unicode string (otherwise, a bytestring is generated).  *method* is either `"xml"`, `"html"` or `"text"` (default is `"xml"`). *xml_declaration*, *default_namespace* and *short_empty_elements* has the same meaning as in `ElementTree.write`.
  """
  ...

def dump(elem: Element[Any] | ElementTree[Any]) -> None:
  """
  Write element tree or element structure to sys.stdout.
  """
  ...

def indent(tree: Element[Any] | ElementTree[Any], space: str='  ', level: int=0) -> None:
  """
  Indent an XML document by inserting newlines and indentation space after elements.
  """
  ...

def parse(source: _FileRead, parser: XMLParser[Any] | None=None) -> ElementTree[Element]:
  """
  Parse XML document into element tree.
  """
  ...

def iterparse(source: _FileRead, events: Iterable[_EventType]) -> _IterParseIterator[Any]:
  """
  Incrementally parse XML document into ElementTree.
  """
  ...

def iterparse(source: _FileRead, events: None=None) -> _IterParseIterator[Element[str]]:
  """
  Incrementally parse XML document into ElementTree.
  """
  ...

def iterparse(source: _FileRead, events: Iterable[_EventType], parser: XMLParser | None=None) -> _IterParseIterator[Any]:
  """
  Incrementally parse XML document into ElementTree.
  """
  ...

class XMLPullParser:
  """
  A pull parser suitable for non-blocking applications.  Its input-side API is similar to that of `XMLParser`, but instead of pushing calls to a callback target, `XMLPullParser` collects an internal list of parsing events and lets the user read from it. *events* is a sequence of events to report back.  The supported events are the strings `"start"`, `"end"`, `"comment"`, `"pi"`, `"start-ns"` and `"end-ns"` (the "ns" events are used to get detailed namespace information).
  """

  def feed(self, data: str | ReadableBuffer) -> None:
    """
    Feed encoded data to parser.
    """
    ...

  def close(self) -> None:
    """
    Finish feeding data to parser.
    """
    ...

  def read_events(self) -> Iterator[_EventQueue | tuple[_EventType, _EventT_co]]:
    """
    Return an iterator over currently available (event, elem) pairs.
    """
    ...

  def flush(self) -> None:
    """
    Triggers parsing of any previously fed unparsed data, which can be used to ensure more immediate feedback, in particular with Expat >=2.6.0. The implementation of `flush` temporarily disables reparse deferral with Expat (if currently enabled) and triggers a reparse. Disabling reparse deferral has security consequences; please see
    """
    ...

def XML(text: str | ReadableBuffer, parser: XMLParser | None=None) -> Element:
  """
  Parse XML document from string constant.
  """
  ...

def XMLID(text: str | ReadableBuffer, parser: XMLParser | None=None) -> tuple[Element, dict[str, Element]]:
  """
  Parse XML document from string constant for its IDs.
  """
  ...

fromstring: XML
"""
Declared as `fromstring = XML`.
"""

def fromstringlist(sequence: Sequence[str | ReadableBuffer], parser: XMLParser | None=None) -> Element:
  """
  Parse XML document from sequence of string fragments.
  """
  ...

class TreeBuilder:
  """
  Generic element structure builder.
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
    Flush builder buffers and return toplevel document Element.
    """
    ...

  def data(self, data: str, /) -> None:
    """
    Add text to current element.
    """
    ...

  def start(self, tag: Any, attrs: dict[Any, Any], /) -> Element:
    """
    Open new element and return it.
    """
    ...

  def end(self, tag: str, /) -> Element:
    """
    Close and return current Element.
    """
    ...

  def comment(self, text: str | None, /) -> Element[Any]:
    """
    Create a comment using the comment_factory.
    """
    ...

  def pi(self, target: str, text: str | None=None, /) -> Element[Any]:
    """
    Create a processing instruction using the pi_factory.
    """
    ...

class C14NWriterTarget:
  """
  Canonicalization writer target for the XMLParser.
  """

  def data(self, data: str) -> None:
    """
    Add text to current element.
    """
    ...

  def start_ns(self, prefix: str, uri: str) -> None:
    """
    Begin nanoseconds for `C14NWriterTarget`.
    """
    ...

  def start(self, tag: str, attrs: Mapping[str, str]) -> None:
    """
    Open new element and return it.
    """
    ...

  def end(self, tag: str) -> None:
    """
    Close and return current Element.
    """
    ...

  def comment(self, text: str) -> None:
    """
    Create a comment using the comment_factory.
    """
    ...

  def pi(self, target: str, data: str) -> None:
    """
    Create a processing instruction using the pi_factory.
    """
    ...

class XMLParser:
  """
  Element structure builder for XML source data based on the expat parser.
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
    Finish feeding data to parser and return element structure.
    """
    ...

  def feed(self, data: str | ReadableBuffer, /) -> None:
    """
    Feed encoded data to parser.
    """
    ...

  def flush(self) -> None:
    """
    Triggers parsing of any previously fed unparsed data, which can be used to ensure more immediate feedback, in particular with Expat >=2.6.0. The implementation of `flush` temporarily disables reparse deferral with Expat (if currently enabled) and triggers a reparse. Disabling reparse deferral has security consequences; please see
    """
    ...
