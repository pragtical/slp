"""
W3C Document Object Model implementation for Python.
"""

class Node:
  """
  Class giving the NodeType constants.
  """

  ELEMENT_NODE: int
  """
  Declared as `ELEMENT_NODE = 1`. Use the symbolic name because values can differ between platforms or releases.
  """

  ATTRIBUTE_NODE: int
  """
  Declared as `ATTRIBUTE_NODE = 2`. Use the symbolic name because values can differ between platforms or releases.
  """

  TEXT_NODE: int
  """
  Declared as `TEXT_NODE = 3`. Use the symbolic name because values can differ between platforms or releases.
  """

  CDATA_SECTION_NODE: int
  """
  Declared as `CDATA_SECTION_NODE = 4`. Use the symbolic name because values can differ between platforms or releases.
  """

  ENTITY_REFERENCE_NODE: int
  """
  Declared as `ENTITY_REFERENCE_NODE = 5`. Use the symbolic name because values can differ between platforms or releases.
  """

  ENTITY_NODE: int
  """
  Declared as `ENTITY_NODE = 6`. Use the symbolic name because values can differ between platforms or releases.
  """

  PROCESSING_INSTRUCTION_NODE: int
  """
  Declared as `PROCESSING_INSTRUCTION_NODE = 7`. Use the symbolic name because values can differ between platforms or releases.
  """

  COMMENT_NODE: int
  """
  Declared as `COMMENT_NODE = 8`. Use the symbolic name because values can differ between platforms or releases.
  """

  DOCUMENT_NODE: int
  """
  Declared as `DOCUMENT_NODE = 9`. Use the symbolic name because values can differ between platforms or releases.
  """

  DOCUMENT_TYPE_NODE: int
  """
  Declared as `DOCUMENT_TYPE_NODE = 10`. Use the symbolic name because values can differ between platforms or releases.
  """

  DOCUMENT_FRAGMENT_NODE: int
  """
  Declared as `DOCUMENT_FRAGMENT_NODE = 11`. Use the symbolic name because values can differ between platforms or releases.
  """

  NOTATION_NODE: int
  """
  Declared as `NOTATION_NODE = 12`. Use the symbolic name because values can differ between platforms or releases.
  """

INDEX_SIZE_ERR: int
"""
Declared as `INDEX_SIZE_ERR = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

DOMSTRING_SIZE_ERR: int
"""
Declared as `DOMSTRING_SIZE_ERR = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

HIERARCHY_REQUEST_ERR: int
"""
Declared as `HIERARCHY_REQUEST_ERR = 3`. Use the symbolic name because values can differ between platforms or releases.
"""

WRONG_DOCUMENT_ERR: int
"""
Declared as `WRONG_DOCUMENT_ERR = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

INVALID_CHARACTER_ERR: int
"""
Declared as `INVALID_CHARACTER_ERR = 5`. Use the symbolic name because values can differ between platforms or releases.
"""

NO_DATA_ALLOWED_ERR: int
"""
Declared as `NO_DATA_ALLOWED_ERR = 6`. Use the symbolic name because values can differ between platforms or releases.
"""

NO_MODIFICATION_ALLOWED_ERR: int
"""
Declared as `NO_MODIFICATION_ALLOWED_ERR = 7`. Use the symbolic name because values can differ between platforms or releases.
"""

NOT_FOUND_ERR: int
"""
Declared as `NOT_FOUND_ERR = 8`. Use the symbolic name because values can differ between platforms or releases.
"""

NOT_SUPPORTED_ERR: int
"""
Declared as `NOT_SUPPORTED_ERR = 9`. Use the symbolic name because values can differ between platforms or releases.
"""

INUSE_ATTRIBUTE_ERR: int
"""
Declared as `INUSE_ATTRIBUTE_ERR = 10`. Use the symbolic name because values can differ between platforms or releases.
"""

INVALID_STATE_ERR: int
"""
Declared as `INVALID_STATE_ERR = 11`. Use the symbolic name because values can differ between platforms or releases.
"""

SYNTAX_ERR: int
"""
Declared as `SYNTAX_ERR = 12`. Use the symbolic name because values can differ between platforms or releases.
"""

INVALID_MODIFICATION_ERR: int
"""
Declared as `INVALID_MODIFICATION_ERR = 13`. Use the symbolic name because values can differ between platforms or releases.
"""

NAMESPACE_ERR: int
"""
Declared as `NAMESPACE_ERR = 14`. Use the symbolic name because values can differ between platforms or releases.
"""

INVALID_ACCESS_ERR: int
"""
Declared as `INVALID_ACCESS_ERR = 15`. Use the symbolic name because values can differ between platforms or releases.
"""

VALIDATION_ERR: int
"""
Declared as `VALIDATION_ERR = 16`. Use the symbolic name because values can differ between platforms or releases.
"""

class DOMException(Exception):
  """
  Abstract base class for DOM exceptions. Exceptions with specific codes are specializations of this class.
  """

  code: int
  """
  Read `value.code` on a `DOMException` instance. The annotated type is `int`.
  """

class IndexSizeErr(DOMException):
  """
  Raised when an index or size parameter to a method is negative or exceeds the allowed values.
  """

  code: Literal[1]
  """
  Read `value.code` on a `IndexSizeErr` instance. The annotated type is `Literal[1]`.
  """

class DomstringSizeErr(DOMException):
  """
  Raised when a specified range of text does not fit into a string. This is not known to be used in the Python DOM implementations, but may be received from DOM implementations not written in Python.
  """

  code: Literal[2]
  """
  Read `value.code` on a `DomstringSizeErr` instance. The annotated type is `Literal[2]`.
  """

class HierarchyRequestErr(DOMException):
  """
  Raised when an attempt is made to insert a node where the node type is not allowed.
  """

  code: Literal[3]
  """
  Read `value.code` on a `HierarchyRequestErr` instance. The annotated type is `Literal[3]`.
  """

class WrongDocumentErr(DOMException):
  """
  Raised when a node is inserted in a different document than it currently belongs to, and the implementation does not support migrating the node from one document to the other.
  """

  code: Literal[4]
  """
  Read `value.code` on a `WrongDocumentErr` instance. The annotated type is `Literal[4]`.
  """

class InvalidCharacterErr(DOMException):
  """
  This exception is raised when a string parameter contains a character that is not permitted in the context it's being used in by the XML 1.0 recommendation. For example, attempting to create an `Element` node with a space in the element type name will cause this error to be raised.
  """

  code: Literal[5]
  """
  Read `value.code` on a `InvalidCharacterErr` instance. The annotated type is `Literal[5]`.
  """

class NoDataAllowedErr(DOMException):
  """
  This is raised if data is specified for a node which does not support data.
  """

  code: Literal[6]
  """
  Read `value.code` on a `NoDataAllowedErr` instance. The annotated type is `Literal[6]`.
  """

class NoModificationAllowedErr(DOMException):
  """
  Raised on attempts to modify an object where modifications are not allowed (such as for read-only nodes).
  """

  code: Literal[7]
  """
  Read `value.code` on a `NoModificationAllowedErr` instance. The annotated type is `Literal[7]`.
  """

class NotFoundErr(DOMException):
  """
  Exception when a node does not exist in the referenced context.  For example,
  """

  code: Literal[8]
  """
  Read `value.code` on a `NotFoundErr` instance. The annotated type is `Literal[8]`.
  """

class NotSupportedErr(DOMException):
  """
  Raised when the implementation does not support the requested type of object or operation.
  """

  code: Literal[9]
  """
  Read `value.code` on a `NotSupportedErr` instance. The annotated type is `Literal[9]`.
  """

class InuseAttributeErr(DOMException):
  """
  Raised when an attempt is made to insert an `Attr` node that is already present elsewhere in the document.
  """

  code: Literal[10]
  """
  Read `value.code` on a `InuseAttributeErr` instance. The annotated type is `Literal[10]`.
  """

class InvalidStateErr(DOMException):
  """
  Raised when an attempt is made to use an object that is not defined or is no longer usable.
  """

  code: Literal[11]
  """
  Read `value.code` on a `InvalidStateErr` instance. The annotated type is `Literal[11]`.
  """

class SyntaxErr(DOMException):
  """
  Raised when an invalid or illegal string is specified.
  """

  code: Literal[12]
  """
  Read `value.code` on a `SyntaxErr` instance. The annotated type is `Literal[12]`.
  """

class InvalidModificationErr(DOMException):
  """
  Raised when an attempt is made to modify the type of a node.
  """

  code: Literal[13]
  """
  Read `value.code` on a `InvalidModificationErr` instance. The annotated type is `Literal[13]`.
  """

class NamespaceErr(DOMException):
  """
  If an attempt is made to change any object in a way that is not permitted with regard to the Namespaces in XML  recommendation, this exception is raised.
  """

  code: Literal[14]
  """
  Read `value.code` on a `NamespaceErr` instance. The annotated type is `Literal[14]`.
  """

class InvalidAccessErr(DOMException):
  """
  Raised if a parameter or an operation is not supported on the underlying object.
  """

  code: Literal[15]
  """
  Read `value.code` on a `InvalidAccessErr` instance. The annotated type is `Literal[15]`.
  """

class ValidationErr(DOMException):
  """
  Raised when an operation would make the document invalid with respect to partial validity. This is not known to be used in the Python DOM implementations, but may be received from DOM implementations not written in Python.
  """

  code: Literal[16]
  """
  Read `value.code` on a `ValidationErr` instance. The annotated type is `Literal[16]`.
  """

class UserDataHandler:
  """
  Class giving the operation constants for UserDataHandler.handle().
  """

  NODE_CLONED: int
  """
  Declared as `NODE_CLONED = 1`. Use the symbolic name because values can differ between platforms or releases.
  """

  NODE_IMPORTED: int
  """
  Declared as `NODE_IMPORTED = 2`. Use the symbolic name because values can differ between platforms or releases.
  """

  NODE_DELETED: int
  """
  Declared as `NODE_DELETED = 3`. Use the symbolic name because values can differ between platforms or releases.
  """

  NODE_RENAMED: int
  """
  Declared as `NODE_RENAMED = 4`. Use the symbolic name because values can differ between platforms or releases.
  """

XML_NAMESPACE: str
"""
Declared as `XML_NAMESPACE = 'http://www.w3.org/XML/1998/namespace'`. Use the symbolic name because values can differ between platforms or releases.
"""

XMLNS_NAMESPACE: str
"""
Declared as `XMLNS_NAMESPACE = 'http://www.w3.org/2000/xmlns/'`. Use the symbolic name because values can differ between platforms or releases.
"""

XHTML_NAMESPACE: str
"""
Declared as `XHTML_NAMESPACE = 'http://www.w3.org/1999/xhtml'`. Use the symbolic name because values can differ between platforms or releases.
"""

EMPTY_NAMESPACE: None
"""
The value used to indicate that no namespace is associated with a node in the DOM.  This is typically found as the `Node.namespaceURI` of a node, or used as the *namespaceURI* parameter to a namespaces-specific method.
"""

EMPTY_PREFIX: None
"""
Reference `xml.dom.EMPTY_PREFIX` by name instead of assuming a particular numeric value. Check availability with `hasattr(xml.dom, 'EMPTY_PREFIX')` on other platforms.
"""

def getDOMImplementation(name: str | None=None, features: str | Iterable[tuple[str, str | None]]=()) -> DOMImplementation:
  """
  Return a suitable DOM implementation. The *name* is either well-known, the module name of a DOM implementation, or `None`. If it is not `None`, imports the corresponding module and returns a `DOMImplementation` object if the import succeeds.  If no name is given, and if the environment variable
  """
  ...

def registerDOMImplementation(name: str, factory: Callable[[], DOMImplementation]) -> None:
  """
  Register the *factory* function with the name *name*.  The factory function should return an object which implements the `DOMImplementation` interface.  The factory function can return the same object every time, or a new one for each call, as appropriate for the specific implementation (e.g. if that implementation supports some customization).
  """
  ...
