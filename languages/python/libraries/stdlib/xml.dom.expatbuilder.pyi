"""
Facility to use the Expat parser to load a minidom instance from a string or file.
"""

TEXT_NODE: Node.TEXT_NODE
"""
Declared as `TEXT_NODE = Node.TEXT_NODE`. Use the symbolic name because values can differ between platforms or releases.
"""

CDATA_SECTION_NODE: Node.CDATA_SECTION_NODE
"""
Declared as `CDATA_SECTION_NODE = Node.CDATA_SECTION_NODE`. Use the symbolic name because values can differ between platforms or releases.
"""

DOCUMENT_NODE: Node.DOCUMENT_NODE
"""
Declared as `DOCUMENT_NODE = Node.DOCUMENT_NODE`. Use the symbolic name because values can differ between platforms or releases.
"""

FILTER_ACCEPT: DOMBuilderFilter.FILTER_ACCEPT
"""
Declared as `FILTER_ACCEPT = DOMBuilderFilter.FILTER_ACCEPT`. Use the symbolic name because values can differ between platforms or releases.
"""

FILTER_REJECT: DOMBuilderFilter.FILTER_REJECT
"""
Declared as `FILTER_REJECT = DOMBuilderFilter.FILTER_REJECT`. Use the symbolic name because values can differ between platforms or releases.
"""

FILTER_SKIP: DOMBuilderFilter.FILTER_SKIP
"""
Declared as `FILTER_SKIP = DOMBuilderFilter.FILTER_SKIP`. Use the symbolic name because values can differ between platforms or releases.
"""

FILTER_INTERRUPT: DOMBuilderFilter.FILTER_INTERRUPT
"""
Declared as `FILTER_INTERRUPT = DOMBuilderFilter.FILTER_INTERRUPT`. Use the symbolic name because values can differ between platforms or releases.
"""

theDOMImplementation: DOMImplementation
"""
Access `xml.dom.expatbuilder.theDOMImplementation` as a `DOMImplementation` value after importing `xml.dom.expatbuilder`.
"""

class ElementInfo:
  """
  Object that represents content-model information for an element.
  """

  tagName: str
  """
  Read `value.tagName` on a `ElementInfo` instance. The annotated type is `str`.
  """

  def getAttributeType(self, aname: str) -> TypeInfo:
    """
    Look up the declared attribute type in the element’s document type definition.
    """
    ...

  def getAttributeTypeNS(self, namespaceURI: str | None, localName: str) -> TypeInfo:
    """
    Returns `minidom._no_type`.
    """
    ...

  def isElementContent(self) -> bool:
    """
    Return whether `ElementInfo` is element content.
    """
    ...

  def isEmpty(self) -> bool:
    """
    Returns true iff this element is declared to have an EMPTY content model.
    """
    ...

  def isId(self, aname: str) -> bool:
    """
    Returns true iff the named attribute is a DTD-style ID.
    """
    ...

  def isIdNS(self, euri: str, ename: str, auri: str, aname: str) -> bool:
    """
    Returns true iff the identified attribute is a DTD-style ID.
    """
    ...

class ExpatBuilder:
  """
  Document builder that uses Expat to build a ParsedXML.DOM document instance.
  """

  document: Document
  """
  Read `value.document` on a `ExpatBuilder` instance. The annotated type is `Document`.
  """

  curNode: DocumentFragment | Element | Document
  """
  Read `value.curNode` on a `ExpatBuilder` instance. The annotated type is `DocumentFragment | Element | Document`.
  """

  def createParser(self) -> XMLParserType:
    """
    Create a new parser object.
    """
    ...

  def getParser(self) -> XMLParserType:
    """
    Return the parser object, creating a new one if needed.
    """
    ...

  def reset(self) -> None:
    """
    Free all data structures used during DOM construction.
    """
    ...

  def install(self, parser: XMLParserType) -> None:
    """
    Install the callbacks needed to build the DOM into the parser.
    """
    ...

  def parseFile(self, file: SupportsRead[ReadableBuffer | str]) -> Document:
    """
    Parse a document from a file object, returning the document node.
    """
    ...

  def parseString(self, string: str | ReadableBuffer) -> Document:
    """
    Parse a document from a string, returning the document node.
    """
    ...

  def start_doctype_decl_handler(self, doctypeName: str, systemId: str | None, publicId: str | None, has_internal_subset: bool) -> None:
    """
    Expat callback for start doctype decl events. The builder invokes this hook as it constructs the DOM tree.
    """
    ...

  def end_doctype_decl_handler(self) -> None:
    """
    Expat callback for end doctype decl events. The builder invokes this hook as it constructs the DOM tree.
    """
    ...

  def pi_handler(self, target: str, data: str) -> None:
    """
    Expat callback for pi events. The builder invokes this hook as it constructs the DOM tree.
    """
    ...

  def character_data_handler_cdata(self, data: str) -> None:
    """
    Character data handler cdata for `ExpatBuilder`. For a `ExpatBuilder` instance, call `obj.character_data_handler_cdata(data)`.
    """
    ...

  def character_data_handler(self, data: str) -> None:
    """
    Expat callback for character data events. The builder invokes this hook as it constructs the DOM tree.
    """
    ...

  def start_cdata_section_handler(self) -> None:
    """
    Expat callback for start cdata section events. The builder invokes this hook as it constructs the DOM tree.
    """
    ...

  def end_cdata_section_handler(self) -> None:
    """
    Expat callback for end cdata section events. The builder invokes this hook as it constructs the DOM tree.
    """
    ...

  def entity_decl_handler(self, entityName: str, is_parameter_entity: bool, value: str | None, base: str | None, systemId: str, publicId: str | None, notationName: str | None) -> None:
    """
    Expat callback for entity decl events. The builder invokes this hook as it constructs the DOM tree.
    """
    ...

  def notation_decl_handler(self, notationName: str, base: str | None, systemId: str, publicId: str | None) -> None:
    """
    Expat callback for notation decl events. The builder invokes this hook as it constructs the DOM tree.
    """
    ...

  def comment_handler(self, data: str) -> None:
    """
    Expat callback for comment events. The builder invokes this hook as it constructs the DOM tree.
    """
    ...

  def external_entity_ref_handler(self, context: str, base: str | None, systemId: str | None, publicId: str | None) -> int:
    """
    Expat callback for external entity ref events. The builder invokes this hook as it constructs the DOM tree.
    """
    ...

  def first_element_handler(self, name: str, attributes: list[str]) -> None:
    """
    Expat callback for first element events. The builder invokes this hook as it constructs the DOM tree.
    """
    ...

  def start_element_handler(self, name: str, attributes: list[str]) -> None:
    """
    Expat callback for start element events. The builder invokes this hook as it constructs the DOM tree.
    """
    ...

  def end_element_handler(self, name: str) -> None:
    """
    Expat callback for end element events. The builder invokes this hook as it constructs the DOM tree.
    """
    ...

  def element_decl_handler(self, name: str, model: _Model) -> None:
    """
    Expat callback for element decl events. The builder invokes this hook as it constructs the DOM tree.
    """
    ...

  def attlist_decl_handler(self, elem: str, name: str, type: str, default: str | None, required: bool) -> None:
    """
    Expat callback for attlist decl events. The builder invokes this hook as it constructs the DOM tree.
    """
    ...

  def xml_decl_handler(self, version: str, encoding: str | None, standalone: int) -> None:
    """
    Expat callback for XML decl events. The builder invokes this hook as it constructs the DOM tree.
    """
    ...

class FilterVisibilityController:
  """
  Wrapper around a DOMBuilderFilter which implements the checks to make the whatToShow filter attribute work.
  """

  filter: DOMBuilderFilter
  """
  Read `value.filter` on a `FilterVisibilityController` instance. The annotated type is `DOMBuilderFilter`.
  """

  def startContainer(self, node: Node) -> int:
    """
    Begin container for `FilterVisibilityController`.
    """
    ...

  def acceptNode(self, node: Node) -> int:
    """
    Accept node for `FilterVisibilityController`. For a `FilterVisibilityController` instance, call `obj.acceptNode(node)`.
    """
    ...

class FilterCrutch:
  """
  Represents filter crutch in `xml.dom.expatbuilder`. Refer to it as `xml.dom.expatbuilder.FilterCrutch` in annotations and type checks.
  """

class Rejecter(FilterCrutch):
  """
  Extends `FilterCrutch` for rejecter. Use `start_element_handler` and `end_element_handler` to work with an instance.
  """

  def start_element_handler(self, *args: Any) -> None:
    """
    Expat callback for start element events. The builder invokes this hook as it constructs the DOM tree.
    """
    ...

  def end_element_handler(self, *args: Any) -> None:
    """
    Expat callback for end element events. The builder invokes this hook as it constructs the DOM tree.
    """
    ...

class Skipper(FilterCrutch):
  """
  Extends `FilterCrutch` for skipper. Use `start_element_handler` and `end_element_handler` to work with an instance.
  """

  def start_element_handler(self, *args: Any) -> None:
    """
    Expat callback for start element events. The builder invokes this hook as it constructs the DOM tree.
    """
    ...

  def end_element_handler(self, *args: Any) -> None:
    """
    Expat callback for end element events. The builder invokes this hook as it constructs the DOM tree.
    """
    ...

class FragmentBuilder(ExpatBuilder):
  """
  Builder which constructs document fragments given XML source text and a context node.
  """

  fragment: DocumentFragment | None
  """
  Read `value.fragment` on a `FragmentBuilder` instance. Handle `None` before using the value.
  """

  originalDocument: Document
  """
  Read `value.originalDocument` on a `FragmentBuilder` instance. The annotated type is `Document`.
  """

  context: Node
  """
  Read `value.context` on a `FragmentBuilder` instance. The annotated type is `Node`.
  """

  def reset(self) -> None:
    """
    Free all data structures used during DOM construction.
    """
    ...

  def parseFile(self, file: SupportsRead[ReadableBuffer | str]) -> DocumentFragment:
    """
    Parse a document fragment from a file object, returning the fragment node.
    """
    ...

  def parseString(self, string: ReadableBuffer | str) -> DocumentFragment:
    """
    Parse a document fragment from a string, returning the fragment node.
    """
    ...

  def external_entity_ref_handler(self, context: str, base: str | None, systemId: str | None, publicId: str | None) -> int:
    """
    Expat callback for external entity ref events. The builder invokes this hook as it constructs the DOM tree.
    """
    ...

class Namespaces:
  """
  Mix-in class for builders; adds support for namespaces.
  """

  def createParser(self) -> XMLParserType:
    """
    Create a new namespace-handling parser.
    """
    ...

  def install(self, parser: XMLParserType) -> None:
    """
    Insert the namespace-handlers onto the parser.
    """
    ...

  def start_namespace_decl_handler(self, prefix: str | None, uri: str) -> None:
    """
    Push this namespace declaration on our storage.
    """
    ...

  def start_element_handler(self, name: str, attributes: list[str]) -> None:
    """
    Expat callback for start element events. The builder invokes this hook as it constructs the DOM tree.
    """
    ...

  def end_element_handler(self, name: str) -> None:
    """
    Expat callback for end element events. The builder invokes this hook as it constructs the DOM tree.
    """
    ...

class ExpatBuilderNS(Namespaces, ExpatBuilder):
  """
  Document builder that supports namespaces.
  """

class FragmentBuilderNS(Namespaces, FragmentBuilder):
  """
  Fragment builder that supports namespaces.
  """

class ParseEscape(Exception):
  """
  Exception raised to short-circuit parsing in InternalSubsetExtractor.
  """

class InternalSubsetExtractor(ExpatBuilder):
  """
  XML processor which can rip out the internal document type subset.
  """

  subset: str | list[str] | None
  """
  Declared as `subset = None`.
  """

  def getSubset(self) -> str:
    """
    Return the internal subset as a string.
    """
    ...

  def parseFile(self, file: SupportsRead[ReadableBuffer | str]) -> None:
    """
    Parse a document from a file object, returning the document node.
    """
    ...

  def parseString(self, string: str | ReadableBuffer) -> None:
    """
    Parse a document from a string, returning the document node.
    """
    ...

  def start_doctype_decl_handler(self, name: str, publicId: str | None, systemId: str | None, has_internal_subset: bool) -> None:
    """
    Expat callback for start doctype decl events. The builder invokes this hook as it constructs the DOM tree.
    """
    ...

  def end_doctype_decl_handler(self) -> NoReturn:
    """
    Expat callback for end doctype decl events. The builder invokes this hook as it constructs the DOM tree.
    """
    ...

  def start_element_handler(self, name: str, attrs: list[str]) -> NoReturn:
    """
    Expat callback for start element events. The builder invokes this hook as it constructs the DOM tree.
    """
    ...

def parse(file: str | SupportsRead[ReadableBuffer | str], namespaces: bool=True) -> Document:
  """
  Parse a document, returning the resulting Document node.
  """
  ...

def parseString(string: str | ReadableBuffer, namespaces: bool=True) -> Document:
  """
  Parse a document from a string, returning the resulting Document node.
  """
  ...

def parseFragment(file: str | SupportsRead[ReadableBuffer | str], context: Node, namespaces: bool=True) -> DocumentFragment:
  """
  Parse a fragment of a document, given the context from which it was originally extracted. context should be the parent of the node(s) which are in the fragment.
  """
  ...

def parseFragmentString(string: str | ReadableBuffer, context: Node, namespaces: bool=True) -> DocumentFragment:
  """
  Parse a fragment of a document from a string, given the context from which it was originally extracted. context should be the parent of the node(s) which are in the fragment.
  """
  ...

def makeBuilder(options: Options) -> ExpatBuilderNS | ExpatBuilder:
  """
  Create a builder based on an Options object.
  """
  ...
