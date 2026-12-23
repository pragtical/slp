"""
An XML Reader is the SAX 2 name for an XML parser. XML Parsers should be based on this code.
"""

class XMLReader:
  """
  Interface for reading an XML document using callbacks.
  """

  def parse(self, source: InputSource | _Source) -> None:
    """
    Parse an XML document from a system identifier or an InputSource.
    """
    ...

  def getContentHandler(self) -> _ContentHandlerProtocol:
    """
    Returns the current ContentHandler.
    """
    ...

  def setContentHandler(self, handler: _ContentHandlerProtocol) -> None:
    """
    Registers a new object to receive document content events.
    """
    ...

  def getDTDHandler(self) -> _DTDHandlerProtocol:
    """
    Returns the current DTD handler.
    """
    ...

  def setDTDHandler(self, handler: _DTDHandlerProtocol) -> None:
    """
    Register an object to receive basic DTD-related events.
    """
    ...

  def getEntityResolver(self) -> _EntityResolverProtocol:
    """
    Returns the current EntityResolver.
    """
    ...

  def setEntityResolver(self, resolver: _EntityResolverProtocol) -> None:
    """
    Register an object to resolve external entities.
    """
    ...

  def getErrorHandler(self) -> _ErrorHandlerProtocol:
    """
    Returns the current ErrorHandler.
    """
    ...

  def setErrorHandler(self, handler: _ErrorHandlerProtocol) -> None:
    """
    Register an object to receive error-message events.
    """
    ...

  def setLocale(self, locale: str) -> None:
    """
    Allow an application to set the locale for errors and warnings.
    """
    ...

  def getFeature(self, name: str) -> Literal[0, 1] | bool:
    """
    Looks up and returns the state of a SAX2 feature.
    """
    ...

  def setFeature(self, name: str, state: Literal[0, 1] | bool) -> None:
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

class IncrementalParser(XMLReader):
  """
  This interface adds four extra methods to the XMLReader interface that allow XML parsers to support incremental parsing. Support for this interface is optional, since not all underlying XML parsers support this functionality.
  """

  def parse(self, source: InputSource | _Source) -> None:
    """
    Parse an XML document from a system identifier or an InputSource.
    """
    ...

  def feed(self, data: str | ReadableBuffer) -> None:
    """
    This method gives the raw XML data in the data parameter to the parser and makes it parse the data, emitting the corresponding events. It is allowed for XML constructs to be split across several calls to feed.
    """
    ...

  def prepareParser(self, source: InputSource) -> None:
    """
    This method is called by the parse implementation to allow the SAX 2.0 driver to prepare itself for parsing.
    """
    ...

  def close(self) -> None:
    """
    This method is called when the entire XML document has been passed to the parser through the feed method, to notify the parser that there are no more data. This allows the parser to do the final checks on the document and empty the internal data buffer.
    """
    ...

  def reset(self) -> None:
    """
    This method is called after close has been called to reset the parser so that it is ready to parse new documents. The results of calling parse or feed after close without calling reset are undefined.
    """
    ...

class Locator:
  """
  Interface for associating a SAX event with a document location. A locator object will return valid results only during calls to DocumentHandler methods; at any other time, the results are unpredictable.
  """

  def getColumnNumber(self) -> int | None:
    """
    Return the column number where the current event ends.
    """
    ...

  def getLineNumber(self) -> int | None:
    """
    Return the line number where the current event ends.
    """
    ...

  def getPublicId(self) -> str | None:
    """
    Return the public identifier for the current event.
    """
    ...

  def getSystemId(self) -> str | None:
    """
    Return the system identifier for the current event.
    """
    ...

class InputSource:
  """
  Encapsulation of the information needed by the XMLReader to read entities.
  """

  def setPublicId(self, public_id: str | None) -> None:
    """
    Sets the public identifier of this InputSource.
    """
    ...

  def getPublicId(self) -> str | None:
    """
    Returns the public identifier of this InputSource.
    """
    ...

  def setSystemId(self, system_id: str | None) -> None:
    """
    Sets the system identifier of this InputSource.
    """
    ...

  def getSystemId(self) -> str | None:
    """
    Returns the system identifier of this InputSource.
    """
    ...

  def setEncoding(self, encoding: str | None) -> None:
    """
    Sets the character encoding of this InputSource.
    """
    ...

  def getEncoding(self) -> str | None:
    """
    Get the character encoding of this InputSource.
    """
    ...

  def setByteStream(self, bytefile: _SupportsReadClose[bytes] | None) -> None:
    """
    Set the byte stream (a Python file-like object which does not perform byte-to-character conversion) for this input source.
    """
    ...

  def getByteStream(self) -> _SupportsReadClose[bytes] | None:
    """
    Get the byte stream for this input source.
    """
    ...

  def setCharacterStream(self, charfile: _SupportsReadClose[str] | None) -> None:
    """
    Set the character stream for this input source. (The stream must be a Python 2.0 Unicode-wrapped file-like that performs conversion to Unicode strings.)
    """
    ...

  def getCharacterStream(self) -> _SupportsReadClose[str] | None:
    """
    Get the character stream for this input source.
    """
    ...

class AttributesImpl:
  """
  Implementation of the Attributes interface.
  """

  def getLength(self) -> int:
    """
    Returns `len(self._attrs)`.
    """
    ...

  def getType(self, name: str) -> str:
    """
    Read type from `AttributesImpl`.
    """
    ...

  def getValue(self, name: _AttrKey) -> str:
    """
    Returns `self._attrs[name]`.
    """
    ...

  def getValueByQName(self, name: str) -> str:
    """
    Returns `self._attrs[name]`.
    """
    ...

  def getNameByQName(self, name: str) -> _AttrKey:
    """
    Read name by q name from `AttributesImpl`.
    """
    ...

  def getQNameByName(self, name: _AttrKey) -> str:
    """
    Read q name by name from `AttributesImpl`.
    """
    ...

  def getNames(self) -> list[_AttrKey]:
    """
    Returns `list(self._attrs.keys())`.
    """
    ...

  def getQNames(self) -> list[str]:
    """
    Returns `list(self._attrs.keys())`.
    """
    ...

  def keys(self) -> list[_AttrKey]:
    """
    Returns `list(self._attrs.keys())`.
    """
    ...

  def get(self, name: _AttrKey, alternative: None=None) -> str | None:
    """
    Returns `self._attrs.get(name, alternative)`.
    """
    ...

  def get(self, name: _AttrKey, alternative: str) -> str:
    """
    Returns `self._attrs.get(name, alternative)`.
    """
    ...

  def copy(self) -> AttributesImpl:
    """
    Returns `self.__class__(self._attrs)`.
    """
    ...

  def items(self) -> list[tuple[_AttrKey, str]]:
    """
    Returns `list(self._attrs.items())`.
    """
    ...

  def values(self) -> list[str]:
    """
    Returns `list(self._attrs.values())`.
    """
    ...

class AttributesNSImpl:
  """
  Namespace-aware variant of `AttributesImpl`, which will be passed to
  """

  def getValue(self, name: _NSName) -> str:
    """
    Read value from `AttributesNSImpl`.
    """
    ...

  def getNameByQName(self, name: str) -> _NSName:
    """
    Read name by q name from `AttributesNSImpl`.
    """
    ...

  def getQNameByName(self, name: _NSName) -> str:
    """
    Returns `self._qnames[name]`.
    """
    ...

  def getNames(self) -> list[_NSName]:
    """
    Read names from `AttributesNSImpl`.
    """
    ...

  def keys(self) -> list[_NSName]:
    """
    Keys using `AttributesNSImpl`. The result is returned as `list[_NSName]`.
    """
    ...

  def get(self, name: _NSName, alternative: None=None) -> str | None:
    """
    Retrieve the current value from `AttributesNSImpl`.
    """
    ...

  def get(self, name: _NSName, alternative: str) -> str:
    """
    Retrieve the current value from `AttributesNSImpl`.
    """
    ...

  def items(self) -> list[tuple[_NSName, str]]:
    """
    Items using `AttributesNSImpl`. The result is returned as `list[tuple[_NSName, str]]`.
    """
    ...
