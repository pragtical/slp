"""
Simple API for XML (SAX) implementation for Python.
"""

default_parser_list: list[str]
"""
The list of the names of modules which are tried by `make_parser` after the modules named in its *parser_list* argument. It contains `'xml.sax.expatreader'`, or, if the
"""

def make_parser(parser_list: Iterable[str]=()) -> XMLReader:
  """
  Creates and returns a SAX parser.
  """
  ...

def parse(source: _Source, handler: ContentHandler, errorHandler: ErrorHandler=...) -> None:
  """
  Parse an XML document with the default parser.
  """
  ...

def parseString(string: ReadableBuffer | str, handler: ContentHandler, errorHandler: ErrorHandler | None=...) -> None:
  """
  Parse an XML document from a string with the default parser.
  """
  ...

class SAXException(Exception):
  """
  Encapsulate an XML error or warning.  This class can contain basic error or warning information from either the XML parser or the application: it can be subclassed to provide additional functionality or to add localization.  Note that although the handlers defined in the
  """

  def getMessage(self) -> str:
    """
    Return a human-readable message describing the error condition.
    """
    ...

  def getException(self) -> Exception | None:
    """
    Return an encapsulated exception object, or `None`.
    """
    ...

class SAXNotRecognizedException(SAXException):
  """
  Subclass of `SAXException` raised when a SAX
  """

class SAXNotSupportedException(SAXException):
  """
  Subclass of `SAXException` raised when a SAX
  """

class SAXParseException(SAXException):
  """
  Subclass of `SAXException` raised on parse errors. Instances of this class are passed to the methods of the SAX
  """

  def getColumnNumber(self) -> int | None:
    """
    Call `obj.getColumnNumber()` on a `SAXParseException` instance. Check for `None` before using the result.
    """
    ...

  def getLineNumber(self) -> int | None:
    """
    Call `obj.getLineNumber()` on a `SAXParseException` instance. Check for `None` before using the result.
    """
    ...

  def getPublicId(self) -> str | None:
    """
    Call `obj.getPublicId()` on a `SAXParseException` instance. Check for `None` before using the result.
    """
    ...

  def getSystemId(self) -> str | None:
    """
    Call `obj.getSystemId()` on a `SAXParseException` instance. Check for `None` before using the result.
    """
    ...

class SAXReaderNotAvailable(SAXNotSupportedException):
  """
  Subclass of `SAXNotSupportedException` raised when no parser is available.  A parser module raises it when it is imported or during parsing if the parser it provides cannot be used, and `make_parser` raises it if no module from the tried ones provides a usable parser.
  """

class ContentHandler:
  """
  Use `xml.sax.ContentHandler` in annotations or in `isinstance(value, xml.sax.ContentHandler)` for runtime classes.
  """

  def setDocumentLocator(self, locator: xmlreader.Locator) -> None:
    """
    Call `obj.setDocumentLocator(locator)` on a `ContentHandler` instance. The operation returns no value.
    """
    ...

  def startDocument(self) -> None:
    """
    Call `obj.startDocument()` on a `ContentHandler` instance. The operation returns no value.
    """
    ...

  def endDocument(self) -> None:
    """
    Call `obj.endDocument()` on a `ContentHandler` instance. The operation returns no value.
    """
    ...

  def startPrefixMapping(self, prefix: str | None, uri: str) -> None:
    """
    Call `obj.startPrefixMapping(prefix, uri)` on a `ContentHandler` instance. The operation returns no value.
    """
    ...

  def endPrefixMapping(self, prefix: str | None) -> None:
    """
    Call `obj.endPrefixMapping(prefix)` on a `ContentHandler` instance. The operation returns no value.
    """
    ...

  def startElement(self, name: str, attrs: xmlreader.AttributesImpl) -> None:
    """
    Call `obj.startElement(name, attrs)` on a `ContentHandler` instance. The operation returns no value.
    """
    ...

  def endElement(self, name: str) -> None:
    """
    Call `obj.endElement(name)` on a `ContentHandler` instance. The operation returns no value.
    """
    ...

  def startElementNS(self, name: tuple[str | None, str], qname: str | None, attrs: xmlreader.AttributesNSImpl) -> None:
    """
    Call `obj.startElementNS(name, qname, attrs)` on a `ContentHandler` instance. The operation returns no value.
    """
    ...

  def endElementNS(self, name: tuple[str | None, str], qname: str | None) -> None:
    """
    Call `obj.endElementNS(name, qname)` on a `ContentHandler` instance. The operation returns no value.
    """
    ...

  def characters(self, content: str) -> None:
    """
    Call `obj.characters(content)` on a `ContentHandler` instance. The operation returns no value.
    """
    ...

  def ignorableWhitespace(self, whitespace: str) -> None:
    """
    Call `obj.ignorableWhitespace(whitespace)` on a `ContentHandler` instance. The operation returns no value.
    """
    ...

  def processingInstruction(self, target: str, data: str) -> None:
    """
    Call `obj.processingInstruction(target, data)` on a `ContentHandler` instance. The operation returns no value.
    """
    ...

  def skippedEntity(self, name: str) -> None:
    """
    Call `obj.skippedEntity(name)` on a `ContentHandler` instance. The operation returns no value.
    """
    ...

class ErrorHandler:
  """
  Use `xml.sax.ErrorHandler` in annotations or in `isinstance(value, xml.sax.ErrorHandler)` for runtime classes.
  """

  def error(self, exception: BaseException) -> NoReturn:
    """
    Call `obj.error(exception)` on a `ErrorHandler` instance. The annotated result is `NoReturn`.
    """
    ...

  def fatalError(self, exception: BaseException) -> NoReturn:
    """
    Call `obj.fatalError(exception)` on a `ErrorHandler` instance. The annotated result is `NoReturn`.
    """
    ...

  def warning(self, exception: BaseException) -> None:
    """
    Call `obj.warning(exception)` on a `ErrorHandler` instance. The operation returns no value.
    """
    ...

class InputSource:
  """
  Use `xml.sax.InputSource` in annotations or in `isinstance(value, xml.sax.InputSource)` for runtime classes.
  """

  def setPublicId(self, public_id: str | None) -> None:
    """
    Call `obj.setPublicId(public_id)` on a `InputSource` instance. The operation returns no value.
    """
    ...

  def getPublicId(self) -> str | None:
    """
    Call `obj.getPublicId()` on a `InputSource` instance. Check for `None` before using the result.
    """
    ...

  def setSystemId(self, system_id: str | None) -> None:
    """
    Call `obj.setSystemId(system_id)` on a `InputSource` instance. The operation returns no value.
    """
    ...

  def getSystemId(self) -> str | None:
    """
    Call `obj.getSystemId()` on a `InputSource` instance. Check for `None` before using the result.
    """
    ...

  def setEncoding(self, encoding: str | None) -> None:
    """
    Call `obj.setEncoding(encoding)` on a `InputSource` instance. The operation returns no value.
    """
    ...

  def getEncoding(self) -> str | None:
    """
    Call `obj.getEncoding()` on a `InputSource` instance. Check for `None` before using the result.
    """
    ...

  def setByteStream(self, bytefile: _SupportsReadClose[bytes] | None) -> None:
    """
    Call `obj.setByteStream(bytefile)` on a `InputSource` instance. The operation returns no value.
    """
    ...

  def getByteStream(self) -> _SupportsReadClose[bytes] | None:
    """
    Call `obj.getByteStream()` on a `InputSource` instance. Check for `None` before using the result.
    """
    ...

  def setCharacterStream(self, charfile: _SupportsReadClose[str] | None) -> None:
    """
    Call `obj.setCharacterStream(charfile)` on a `InputSource` instance. The operation returns no value.
    """
    ...

  def getCharacterStream(self) -> _SupportsReadClose[str] | None:
    """
    Call `obj.getCharacterStream()` on a `InputSource` instance. Check for `None` before using the result.
    """
    ...
