"""
Implementation of the DOM Level 3 'LS-Load' feature.
"""

class Options:
  """
  Features object that has variables set for each DOMBuilder feature.
  """

  namespaces: int
  """
  Read `value.namespaces` on a `Options` instance. The annotated type is `int`.
  """

  namespace_declarations: bool
  """
  Read `value.namespace_declarations` on a `Options` instance. The annotated type is `bool`.
  """

  validation: bool
  """
  Read `value.validation` on a `Options` instance. The annotated type is `bool`.
  """

  external_parameter_entities: bool
  """
  Read `value.external_parameter_entities` on a `Options` instance. The annotated type is `bool`.
  """

  external_general_entities: bool
  """
  Read `value.external_general_entities` on a `Options` instance. The annotated type is `bool`.
  """

  external_dtd_subset: bool
  """
  Read `value.external_dtd_subset` on a `Options` instance. The annotated type is `bool`.
  """

  validate_if_schema: bool
  """
  Read `value.validate_if_schema` on a `Options` instance. The annotated type is `bool`.
  """

  validate: bool
  """
  Read `value.validate` on a `Options` instance. The annotated type is `bool`.
  """

  datatype_normalization: bool
  """
  Read `value.datatype_normalization` on a `Options` instance. The annotated type is `bool`.
  """

  create_entity_ref_nodes: bool
  """
  Read `value.create_entity_ref_nodes` on a `Options` instance. The annotated type is `bool`.
  """

  entities: bool
  """
  Read `value.entities` on a `Options` instance. The annotated type is `bool`.
  """

  whitespace_in_element_content: bool
  """
  Read `value.whitespace_in_element_content` on a `Options` instance. The annotated type is `bool`.
  """

  cdata_sections: bool
  """
  Read `value.cdata_sections` on a `Options` instance. The annotated type is `bool`.
  """

  comments: bool
  """
  Read `value.comments` on a `Options` instance. The annotated type is `bool`.
  """

  charset_overrides_xml_encoding: bool
  """
  Read `value.charset_overrides_xml_encoding` on a `Options` instance. The annotated type is `bool`.
  """

  infoset: bool
  """
  Read `value.infoset` on a `Options` instance. The annotated type is `bool`.
  """

  supported_mediatypes_only: bool
  """
  Read `value.supported_mediatypes_only` on a `Options` instance. The annotated type is `bool`.
  """

  errorHandler: _DOMErrorHandler | None
  """
  Read `value.errorHandler` on a `Options` instance. Handle `None` before using the value.
  """

  filter: DOMBuilderFilter | None
  """
  Read `value.filter` on a `Options` instance. Handle `None` before using the value.
  """

class DOMBuilder:
  """
  Represents DOM builder in `xml.dom.xmlbuilder`. Returned by `xmlbuilder.DOMImplementationLS.createDOMBuilder()`.
  """

  entityResolver: DOMEntityResolver | None
  """
  Read `value.entityResolver` on a `DOMBuilder` instance. Handle `None` before using the value.
  """

  errorHandler: _DOMErrorHandler | None
  """
  Read `value.errorHandler` on a `DOMBuilder` instance. Handle `None` before using the value.
  """

  filter: DOMBuilderFilter | None
  """
  Read `value.filter` on a `DOMBuilder` instance. Handle `None` before using the value.
  """

  ACTION_REPLACE: int
  """
  Declared as `ACTION_REPLACE = 1`. Use the symbolic name because values can differ between platforms or releases.
  """

  ACTION_APPEND_AS_CHILDREN: int
  """
  Declared as `ACTION_APPEND_AS_CHILDREN = 2`. Use the symbolic name because values can differ between platforms or releases.
  """

  ACTION_INSERT_AFTER: int
  """
  Declared as `ACTION_INSERT_AFTER = 3`. Use the symbolic name because values can differ between platforms or releases.
  """

  ACTION_INSERT_BEFORE: int
  """
  Declared as `ACTION_INSERT_BEFORE = 4`. Use the symbolic name because values can differ between platforms or releases.
  """

  def setFeature(self, name: str, state: int) -> None:
    """
    Set feature for `DOMBuilder`.
    """
    ...

  def supportsFeature(self, name: str) -> bool:
    """
    Returns `hasattr(self._options, _name_xform(name))`.
    """
    ...

  def canSetFeature(self, name: str, state: Literal[1, 0]) -> bool:
    """
    Return whether `DOMBuilder` can set feature.
    """
    ...

  def getFeature(self, name: str) -> Any:
    """
    Read feature from `DOMBuilder`.
    """
    ...

  def parseURI(self, uri: str) -> Document:
    """
    Parse URI for `DOMBuilder`.
    """
    ...

  def parse(self, input: DOMInputSource) -> Document:
    """
    Parse a file into a DOM by filename or file object.
    """
    ...

  def parseWithContext(self, input: DOMInputSource, cnode: Node, action: Literal[1, 2, 3, 4]) -> NoReturn:
    """
    Parse with context for `DOMBuilder`.
    """
    ...

class DOMEntityResolver:
  """
  Represents DOM entity resolver in `xml.dom.xmlbuilder`. Use `resolveEntity` to work with an instance.
  """

  def resolveEntity(self, publicId: str | None, systemId: str) -> DOMInputSource:
    """
    Resolve entity for `DOMEntityResolver`. For a `DOMEntityResolver` instance, call `obj.resolveEntity(publicId, systemId)`.
    """
    ...

class DOMInputSource:
  """
  Represents DOM input source in `xml.dom.xmlbuilder`. Pass to `xmlbuilder.DOMBuilder.parse()` and `xmlbuilder.DOMBuilder.parseWithContext()`.
  """

  byteStream: SupportsRead[bytes] | None
  """
  Read `value.byteStream` on a `DOMInputSource` instance. Handle `None` before using the value.
  """

  characterStream: SupportsRead[str] | None
  """
  Read `value.characterStream` on a `DOMInputSource` instance. Handle `None` before using the value.
  """

  stringData: str | None
  """
  Read `value.stringData` on a `DOMInputSource` instance. Handle `None` before using the value.
  """

  encoding: str | None
  """
  Read `value.encoding` on a `DOMInputSource` instance. Handle `None` before using the value.
  """

  publicId: str | None
  """
  Read `value.publicId` on a `DOMInputSource` instance. Handle `None` before using the value.
  """

  systemId: str | None
  """
  Read `value.systemId` on a `DOMInputSource` instance. Handle `None` before using the value.
  """

  baseURI: str | None
  """
  Read `value.baseURI` on a `DOMInputSource` instance. Handle `None` before using the value.
  """

class DOMBuilderFilter:
  """
  Element filter which can be used to tailor construction of a DOM instance.
  """

  FILTER_ACCEPT: int
  """
  Declared as `FILTER_ACCEPT = 1`. Use the symbolic name because values can differ between platforms or releases.
  """

  FILTER_REJECT: int
  """
  Declared as `FILTER_REJECT = 2`. Use the symbolic name because values can differ between platforms or releases.
  """

  FILTER_SKIP: int
  """
  Declared as `FILTER_SKIP = 3`. Use the symbolic name because values can differ between platforms or releases.
  """

  FILTER_INTERRUPT: int
  """
  Declared as `FILTER_INTERRUPT = 4`. Use the symbolic name because values can differ between platforms or releases.
  """

  whatToShow: int
  """
  Read `value.whatToShow` on a `DOMBuilderFilter` instance. The annotated type is `int`.
  """

  def acceptNode(self, element: Node) -> Literal[1, 2, 3, 4]:
    """
    Returns `self.FILTER_ACCEPT`.
    """
    ...

  def startContainer(self, element: Node) -> Literal[1, 2, 3, 4]:
    """
    Returns `self.FILTER_ACCEPT`.
    """
    ...

class DocumentLS:
  """
  Mixin to create documents that conform to the load/save spec.
  """

  async_: bool
  """
  Read `value.async_` on a `DocumentLS` instance. The annotated type is `bool`.
  """

  def abort(self) -> NoReturn:
    """
    Abort using `DocumentLS`. The result is returned as `NoReturn`.
    """
    ...

  def load(self, uri: str) -> NoReturn:
    """
    Load the supplied input into `DocumentLS`.
    """
    ...

  def loadXML(self, source: str) -> NoReturn:
    """
    Load XML for `DocumentLS`.
    """
    ...

  def saveXML(self, snode: Node | None) -> str:
    """
    Save XML for `DocumentLS`.
    """
    ...

class DOMImplementationLS:
  """
  Represents DOM implementation ls in `xml.dom.xmlbuilder`. Use `createDOMBuilder`, `createDOMWriter` and `createDOMInputSource` to work with an instance.
  """

  MODE_SYNCHRONOUS: int
  """
  Declared as `MODE_SYNCHRONOUS = 1`. Use the symbolic name because values can differ between platforms or releases.
  """

  MODE_ASYNCHRONOUS: int
  """
  Declared as `MODE_ASYNCHRONOUS = 2`. Use the symbolic name because values can differ between platforms or releases.
  """

  def createDOMBuilder(self, mode: Literal[1], schemaType: None) -> DOMBuilder:
    """
    Create DOM builder for `DOMImplementationLS`.
    """
    ...

  def createDOMWriter(self) -> NoReturn:
    """
    Create DOM writer for `DOMImplementationLS`.
    """
    ...

  def createDOMInputSource(self) -> DOMInputSource:
    """
    Returns `DOMInputSource()`.
    """
    ...
