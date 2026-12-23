"""
SAX driver for the pyexpat C module. This driver works with pyexpat.__version__ == '2.22'.
"""

version: str
"""
Access `xml.sax.expatreader.version` as a `str` value after importing `xml.sax.expatreader`.
"""

AttributesImpl: xmlreader.AttributesImpl
"""
Declared as `AttributesImpl = xmlreader.AttributesImpl`.
"""

AttributesNSImpl: xmlreader.AttributesNSImpl
"""
Declared as `AttributesNSImpl = xmlreader.AttributesNSImpl`.
"""

class ExpatLocator:
  """
  Locator for use with the ExpatParser class.
  """

  def getColumnNumber(self) -> int | None:
    """
    Return the column number where the current event ends.
    """
    ...

  def getLineNumber(self) -> int:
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

class ExpatParser:
  """
  SAX driver for the pyexpat C module.
  """

  def parse(self, source: xmlreader.InputSource | _Source) -> None:
    """
    Parse an XML document from a URL or an InputSource.
    """
    ...

  def prepareParser(self, source: xmlreader.InputSource) -> None:
    """
    This method is called by the parse implementation to allow the SAX 2.0 driver to prepare itself for parsing.
    """
    ...

  def setContentHandler(self, handler: _ContentHandlerProtocol) -> None:
    """
    Registers a new object to receive document content events.
    """
    ...

  def getFeature(self, name: str) -> _BoolType:
    """
    Looks up and returns the state of a SAX2 feature.
    """
    ...

  def setFeature(self, name: str, state: _BoolType) -> None:
    """
    Sets the state of a SAX2 feature.
    """
    ...

  def getProperty(self, name: Literal['http://xml.org/sax/properties/lexical-handler']) -> LexicalHandler | None:
    """
    Looks up and returns the value of a SAX2 property.
    """
    ...

  def getProperty(self, name: Literal['http://www.python.org/sax/properties/interning-dict']) -> dict[str, Any] | None:
    """
    Looks up and returns the value of a SAX2 property.
    """
    ...

  def getProperty(self, name: Literal['http://xml.org/sax/properties/xml-string']) -> bytes | None:
    """
    Looks up and returns the value of a SAX2 property.
    """
    ...

  def getProperty(self, name: str) -> object:
    """
    Looks up and returns the value of a SAX2 property.
    """
    ...

  def setProperty(self, name: Literal['http://xml.org/sax/properties/lexical-handler'], value: LexicalHandler) -> None:
    """
    Sets the value of a SAX2 property.
    """
    ...

  def setProperty(self, name: Literal['http://www.python.org/sax/properties/interning-dict'], value: dict[str, Any]) -> None:
    """
    Sets the value of a SAX2 property.
    """
    ...

  def setProperty(self, name: str, value: object) -> None:
    """
    Sets the value of a SAX2 property.
    """
    ...

  def feed(self, data: str | ReadableBuffer, isFinal: bool=False) -> None:
    """
    This method gives the raw XML data in the data parameter to the parser and makes it parse the data, emitting the corresponding events. It is allowed for XML constructs to be split across several calls to feed.
    """
    ...

  def flush(self) -> None:
    """
    Push buffered data to the underlying destination before continuing.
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

  def getColumnNumber(self) -> int | None:
    """
    Return the column number where the current event ends.
    """
    ...

  def getLineNumber(self) -> int:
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

  def start_element(self, name: str, attrs: Mapping[str, str]) -> None:
    """
    Delegates to `self._cont_handler.startElement(name, AttributesImpl(attrs))`.
    """
    ...

  def end_element(self, name: str) -> None:
    """
    Delegates to `self._cont_handler.endElement(name)`.
    """
    ...

  def start_element_ns(self, name: str, attrs: Mapping[str, str]) -> None:
    """
    Begin element nanoseconds for `ExpatParser`.
    """
    ...

  def end_element_ns(self, name: str) -> None:
    """
    Finish element nanoseconds for `ExpatParser`.
    """
    ...

  def processing_instruction(self, target: str, data: str) -> None:
    """
    Delegates to `self._cont_handler.processingInstruction(target, data)`.
    """
    ...

  def character_data(self, data: str) -> None:
    """
    Delegates to `self._cont_handler.characters(data)`.
    """
    ...

  def start_namespace_decl(self, prefix: str | None, uri: str) -> None:
    """
    Delegates to `self._cont_handler.startPrefixMapping(prefix, uri)`.
    """
    ...

  def end_namespace_decl(self, prefix: str | None) -> None:
    """
    Delegates to `self._cont_handler.endPrefixMapping(prefix)`.
    """
    ...

  def start_doctype_decl(self, name: str, sysid: str | None, pubid: str | None, has_internal_subset: bool) -> None:
    """
    Delegates to `self._lex_handler_prop.startDTD(name, pubid, sysid)`.
    """
    ...

  def unparsed_entity_decl(self, name: str, base: str | None, sysid: str, pubid: str | None, notation_name: str) -> None:
    """
    Delegates to `self._dtd_handler.unparsedEntityDecl(name, pubid, sysid, notation_name)`.
    """
    ...

  def notation_decl(self, name: str, base: str | None, sysid: str, pubid: str | None) -> None:
    """
    Delegates to `self._dtd_handler.notationDecl(name, pubid, sysid)`.
    """
    ...

  def external_entity_ref(self, context: str, base: str | None, sysid: str, pubid: str | None) -> int:
    """
    External entity ref for `ExpatParser`. For a `ExpatParser` instance, call `obj.external_entity_ref(context, base, sysid, pubid)`.
    """
    ...

  def skipped_entity_handler(self, name: str, is_pe: bool) -> None:
    """
    Expat callback for skipped entity events. The builder invokes this hook as it constructs the DOM tree.
    """
    ...

def create_parser(namespaceHandling: int=0, bufsize: int=65516) -> ExpatParser:
  """
  Returns `ExpatParser(*args, **kwargs)`.
  """
  ...
