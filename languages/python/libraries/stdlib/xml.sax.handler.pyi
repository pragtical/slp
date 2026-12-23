"""
This module contains the core classes of version 2.0 of SAX for Python. This file provides only default classes with absolutely minimum functionality, from which drivers and applications can be subclassed.
"""

version: str
"""
Access `xml.sax.handler.version` as a `str` value after importing `xml.sax.handler`.
"""

class ErrorHandler:
  """
  Basic interface for SAX error handlers.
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

class ContentHandler:
  """
  Interface for receiving logical document content events.
  """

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

  def ignorableWhitespace(self, whitespace: str) -> None:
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

class DTDHandler:
  """
  Handle DTD events.
  """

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

class EntityResolver:
  """
  Basic interface for resolving entities. If you create an object implementing this interface, then register the object with your Parser, the parser will call the method in your object to resolve all external entities. Note that DefaultHandler implements this interface with the default behaviour.
  """

  def resolveEntity(self, publicId: str | None, systemId: str) -> str:
    """
    Resolve the system identifier of an entity and return either the system identifier to read from as a string, or an InputSource to read from.
    """
    ...

feature_namespaces: str
"""
Declared as `feature_namespaces = 'http://xml.org/sax/features/namespaces'`.
"""

feature_namespace_prefixes: str
"""
Declared as `feature_namespace_prefixes = 'http://xml.org/sax/features/namespace-prefixes'`.
"""

feature_string_interning: str
"""
Declared as `feature_string_interning = 'http://xml.org/sax/features/string-interning'`.
"""

feature_validation: str
"""
Declared as `feature_validation = 'http://xml.org/sax/features/validation'`.
"""

feature_external_ges: str
"""
Access `xml.sax.handler.feature_external_ges` as a `str` value after importing `xml.sax.handler`.
"""

feature_external_pes: str
"""
| value: `"http://xml.org/sax/features/external-parameter-entities"` | true: Include all external parameter entities, including the external DTD subset. | false: Do not include any external parameter entities, even the external DTD subset. | access: (parsing) read-only; (not parsing) read/write
"""

all_features: list[str]
"""
List of all features.
"""

property_lexical_handler: str
"""
Declared as `property_lexical_handler = 'http://xml.org/sax/properties/lexical-handler'`.
"""

property_declaration_handler: str
"""
Declared as `property_declaration_handler = 'http://xml.org/sax/properties/declaration-handler'`.
"""

property_dom_node: str
"""
Declared as `property_dom_node = 'http://xml.org/sax/properties/dom-node'`.
"""

property_xml_string: str
"""
Declared as `property_xml_string = 'http://xml.org/sax/properties/xml-string'`.
"""

property_encoding: str
"""
Declared as `property_encoding = 'http://www.python.org/sax/properties/encoding'`.
"""

property_interning_dict: str
"""
| value: `"http://www.python.org/sax/properties/interning-dict"` | data type: Dictionary | description: The dictionary used to intern names, or `None` if names are not interned. Setting it enables interning, as does the
"""

all_properties: list[str]
"""
List of all known property names.
"""

class LexicalHandler:
  """
  Optional SAX2 handler for lexical events.
  """

  def comment(self, content: str) -> None:
    """
    Reports a comment anywhere in the document (including the DTD and outside the document element).
    """
    ...

  def startDTD(self, name: str, public_id: str | None, system_id: str | None) -> None:
    """
    Report the start of the DTD declarations, if the document has an associated DTD.
    """
    ...

  def endDTD(self) -> None:
    """
    Signals the end of DTD declarations.
    """
    ...

  def startCDATA(self) -> None:
    """
    Reports the beginning of a CDATA marked section.
    """
    ...

  def endCDATA(self) -> None:
    """
    Reports the end of a CDATA marked section.
    """
    ...
