"""
A library of useful helper classes to the SAX classes, for the convenience of application and driver writers.
"""

def escape(data: str, entities: Mapping[str, str]={}) -> str:
  """
  Escape &, <, and > in a string of data.
  """
  ...

def unescape(data: str, entities: Mapping[str, str]={}) -> str:
  """
  Unescape &amp;, &lt;, and &gt; in a string of data.
  """
  ...

def quoteattr(data: str, entities: Mapping[str, str]={}) -> str:
  """
  Escape and quote an attribute value.
  """
  ...

class XMLGenerator:
  """
  Content handler which writes the events back as an XML document.
  """

  def startDocument(self) -> None:
    """
    Receive notification of the beginning of a document.
    """
    ...

  def endDocument(self) -> None:
    """
    Receive notification of the end of a document.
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

  def startElement(self, name: str, attrs: xmlreader.AttributesImpl) -> None:
    """
    Signals the start of an element in non-namespace mode.
    """
    ...

  def endElement(self, name: str) -> None:
    """
    Signals the end of an element in non-namespace mode.
    """
    ...

  def startElementNS(self, name: tuple[str | None, str], qname: str | None, attrs: xmlreader.AttributesNSImpl) -> None:
    """
    Signals the start of an element in namespace mode.
    """
    ...

  def endElementNS(self, name: tuple[str | None, str], qname: str | None) -> None:
    """
    Signals the end of an element in namespace mode.
    """
    ...

  def characters(self, content: str) -> None:
    """
    Receive notification of character data.
    """
    ...

  def ignorableWhitespace(self, content: str) -> None:
    """
    Receive notification of ignorable whitespace in element content.
    """
    ...

  def processingInstruction(self, target: str, data: str) -> None:
    """
    Receive notification of a processing instruction.
    """
    ...

class XMLFilterBase:
  """
  This class is designed to sit between an XMLReader and the client application's event handlers. By default, it does nothing but pass requests up to the reader and events on to the handlers unmodified, but subclasses can override specific methods to modify the event stream or the configuration requests as they pass through.
  """

  def error(self, exception: BaseException) -> NoReturn:
    """
    Handle a recoverable error.
    """
    ...

  def fatalError(self, exception: BaseException) -> NoReturn:
    """
    Handle a non-recoverable error.
    """
    ...

  def warning(self, exception: BaseException) -> None:
    """
    Handle a warning.
    """
    ...

  def setDocumentLocator(self, locator: xmlreader.Locator) -> None:
    """
    Called by the parser to give the application a locator for locating the origin of document events.
    """
    ...

  def startDocument(self) -> None:
    """
    Receive notification of the beginning of a document.
    """
    ...

  def endDocument(self) -> None:
    """
    Receive notification of the end of a document.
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

  def startElement(self, name: str, attrs: xmlreader.AttributesImpl) -> None:
    """
    Signals the start of an element in non-namespace mode.
    """
    ...

  def endElement(self, name: str) -> None:
    """
    Signals the end of an element in non-namespace mode.
    """
    ...

  def startElementNS(self, name: tuple[str | None, str], qname: str | None, attrs: xmlreader.AttributesNSImpl) -> None:
    """
    Signals the start of an element in namespace mode.
    """
    ...

  def endElementNS(self, name: tuple[str | None, str], qname: str | None) -> None:
    """
    Signals the end of an element in namespace mode.
    """
    ...

  def characters(self, content: str) -> None:
    """
    Receive notification of character data.
    """
    ...

  def ignorableWhitespace(self, chars: str) -> None:
    """
    Receive notification of ignorable whitespace in element content.
    """
    ...

  def processingInstruction(self, target: str, data: str) -> None:
    """
    Receive notification of a processing instruction.
    """
    ...

  def skippedEntity(self, name: str) -> None:
    """
    Receive notification of a skipped entity.
    """
    ...

  def notationDecl(self, name: str, publicId: str | None, systemId: str) -> None:
    """
    Handle a notation declaration event.
    """
    ...

  def unparsedEntityDecl(self, name: str, publicId: str | None, systemId: str, ndata: str) -> None:
    """
    Handle an unparsed entity declaration event.
    """
    ...

  def resolveEntity(self, publicId: str | None, systemId: str) -> str:
    """
    Resolve the system identifier of an entity and return either the system identifier to read from as a string, or an InputSource to read from.
    """
    ...

  def parse(self, source: xmlreader.InputSource | _Source) -> None:
    """
    Parse an XML document from a system identifier or an InputSource.
    """
    ...

  def setLocale(self, locale: str) -> None:
    """
    Allow an application to set the locale for errors and warnings.
    """
    ...

  def getFeature(self, name: str) -> Literal[1, 0] | bool:
    """
    Looks up and returns the state of a SAX2 feature.
    """
    ...

  def setFeature(self, name: str, state: Literal[1, 0] | bool) -> None:
    """
    Sets the state of a SAX2 feature.
    """
    ...

  def getProperty(self, name: str) -> object:
    """
    Looks up and returns the value of a SAX2 property.
    """
    ...

  def setProperty(self, name: str, value: object) -> None:
    """
    Sets the value of a SAX2 property.
    """
    ...

  def getParent(self) -> xmlreader.XMLReader | None:
    """
    Return the parent reader, or `None` if it is not set.
    """
    ...

  def setParent(self, parent: xmlreader.XMLReader) -> None:
    """
    Set the parent reader, which the events are read from.
    """
    ...

def prepare_input_source(source: xmlreader.InputSource | _Source, base: str='') -> xmlreader.InputSource:
  """
  This function takes an InputSource and an optional base URL and returns a fully resolved InputSource object ready for reading.
  """
  ...
