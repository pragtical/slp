"""
Support for building partial DOM trees from SAX events.
"""

START_ELEMENT: str
"""
Declared as `START_ELEMENT = 'START_ELEMENT'`. Use the symbolic name because values can differ between platforms or releases.
"""

END_ELEMENT: str
"""
Declared as `END_ELEMENT = 'END_ELEMENT'`. Use the symbolic name because values can differ between platforms or releases.
"""

COMMENT: str
"""
Declared as `COMMENT = 'COMMENT'`. Use the symbolic name because values can differ between platforms or releases.
"""

START_DOCUMENT: str
"""
Declared as `START_DOCUMENT = 'START_DOCUMENT'`. Use the symbolic name because values can differ between platforms or releases.
"""

END_DOCUMENT: str
"""
Declared as `END_DOCUMENT = 'END_DOCUMENT'`. Use the symbolic name because values can differ between platforms or releases.
"""

PROCESSING_INSTRUCTION: str
"""
Declared as `PROCESSING_INSTRUCTION = 'PROCESSING_INSTRUCTION'`. Use the symbolic name because values can differ between platforms or releases.
"""

IGNORABLE_WHITESPACE: str
"""
Declared as `IGNORABLE_WHITESPACE = 'IGNORABLE_WHITESPACE'`. Use the symbolic name because values can differ between platforms or releases.
"""

CHARACTERS: str
"""
Declared as `CHARACTERS = 'CHARACTERS'`. Use the symbolic name because values can differ between platforms or releases.
"""

class PullDOM(ContentHandler):
  """
  Content handler which turns SAX events into pull parser events.
  """

  document: Document | None
  """
  Read `value.document` on a `PullDOM` instance. Handle `None` before using the value.
  """

  documentFactory: _DocumentFactory
  """
  Read `value.documentFactory` on a `PullDOM` instance. The annotated type is `_DocumentFactory`.
  """

  firstEvent: list[Incomplete]
  """
  Read `value.firstEvent` on a `PullDOM` instance. The annotated type is `list[Incomplete]`.
  """

  lastEvent: list[Incomplete]
  """
  Read `value.lastEvent` on a `PullDOM` instance. The annotated type is `list[Incomplete]`.
  """

  elementStack: MutableSequence[Element | Document]
  """
  Read `value.elementStack` on a `PullDOM` instance. The annotated type is `MutableSequence[Element | Document]`.
  """

  pending_events: (list[Sequence[tuple[Literal['COMMENT'], str] | tuple[Literal['PROCESSING_INSTRUCTION'], str, str] | None]] | None)
  """
  Read `value.pending_events` on a `PullDOM` instance. Handle `None` before using the value.
  """

  def pop(self) -> Element | Document:
    """
    Pop using `PullDOM`. The result is returned as `Element | Document`.
    """
    ...

  def setDocumentLocator(self, locator: Locator) -> None:
    """
    Called by the parser to give the application a locator for locating the origin of document events.
    """
    ...

  def startPrefixMapping(self, prefix: str | None, uri: str) -> None:
    """
    Begin the scope of a prefix-URI Namespace mapping.
    """
    ...

  def endPrefixMapping(self, prefix: str | None) -> None:
    """
    End the scope of a prefix-URI mapping.
    """
    ...

  def startElementNS(self, name: _NSName, tagName: str | None, attrs: AttributesNSImpl) -> None:
    """
    Signals the start of an element in namespace mode.
    """
    ...

  def endElementNS(self, name: _NSName, tagName: str | None) -> None:
    """
    Signals the end of an element in namespace mode.
    """
    ...

  def startElement(self, name: str, attrs: AttributesImpl) -> None:
    """
    Signals the start of an element in non-namespace mode.
    """
    ...

  def endElement(self, name: str) -> None:
    """
    Signals the end of an element in non-namespace mode.
    """
    ...

  def comment(self, s: str) -> None:
    """
    Comment for `PullDOM`. For a `PullDOM` instance, call `obj.comment(s)`.
    """
    ...

  def processingInstruction(self, target: str, data: str) -> None:
    """
    Receive notification of a processing instruction.
    """
    ...

  def ignorableWhitespace(self, chars: str) -> None:
    """
    Receive notification of ignorable whitespace in element content.
    """
    ...

  def characters(self, chars: str) -> None:
    """
    Receive notification of character data.
    """
    ...

  def startDocument(self) -> None:
    """
    Receive notification of the beginning of a document.
    """
    ...

  def buildDocument(self, uri: str | None, tagname: str | None) -> Element:
    """
    Build document for `PullDOM`.
    """
    ...

  def endDocument(self) -> None:
    """
    Receive notification of the end of a document.
    """
    ...

  def clear(self) -> None:
    """
    clear(): Explicitly release parsing structures
    """
    ...

class ErrorHandler:
  """
  Represents error handler in `xml.dom.pulldom`. Pass to `sax.parse()` and `sax.parseString()`.
  """

  def warning(self, exception: BaseException) -> None:
    """
    Delegates to `print(exception)`.
    """
    ...

  def error(self, exception: BaseException) -> NoReturn:
    """
    Handle an error encountered while processing input in `ErrorHandler`.
    """
    ...

  def fatalError(self, exception: BaseException) -> NoReturn:
    """
    Fatal error for `ErrorHandler`. For a `ErrorHandler` instance, call `obj.fatalError(exception)`.
    """
    ...

class DOMEventStream:
  """
  Stream of the pull parser events.
  """

  stream: _SupportsReadClose[bytes] | _SupportsReadClose[str]
  """
  Read `value.stream` on a `DOMEventStream` instance. The annotated type is `_SupportsReadClose[bytes] | _SupportsReadClose[str]`.
  """

  parser: XMLReader
  """
  Read `value.parser` on a `DOMEventStream` instance. The annotated type is `XMLReader`.
  """

  bufsize: int
  """
  Read `value.bufsize` on a `DOMEventStream` instance. The annotated type is `int`.
  """

  pulldom: PullDOM
  """
  Read `value.pulldom` on a `DOMEventStream` instance. The annotated type is `PullDOM`.
  """

  def getEvent(self) -> _Event | None:
    """
    Return the next (event, node) tuple, or None at the end.
    """
    ...

  def expandNode(self, node: Document) -> None:
    """
    Expand all children of the node into the node.
    """
    ...

  def reset(self) -> None:
    """
    Discard unread events and prepare for parsing a new document.
    """
    ...

  def clear(self) -> None:
    """
    Release the parser and the document.
    """
    ...

class SAX2DOM(PullDOM):
  """
  PullDOM which also adds every created node to the tree.
  """

  def startElementNS(self, name: _NSName, tagName: str | None, attrs: AttributesNSImpl) -> None:
    """
    Signals the start of an element in namespace mode.
    """
    ...

  def startElement(self, name: str, attrs: AttributesImpl) -> None:
    """
    Signals the start of an element in non-namespace mode.
    """
    ...

  def processingInstruction(self, target: str, data: str) -> None:
    """
    Receive notification of a processing instruction.
    """
    ...

  def ignorableWhitespace(self, chars: str) -> None:
    """
    Receive notification of ignorable whitespace in element content.
    """
    ...

  def characters(self, chars: str) -> None:
    """
    Receive notification of character data.
    """
    ...

default_bufsize: int
"""
Default value for the *bufsize* parameter to `parse`.
"""

def parse(stream_or_string: str | _SupportsReadClose[bytes] | _SupportsReadClose[str], parser: XMLReader | None=None, bufsize: int | None=None) -> DOMEventStream:
  """
  Return a DOMEventStream for the given file name or file object.
  """
  ...

def parseString(string: str, parser: XMLReader | None=None) -> DOMEventStream:
  """
  Return a DOMEventStream for the given string.
  """
  ...
