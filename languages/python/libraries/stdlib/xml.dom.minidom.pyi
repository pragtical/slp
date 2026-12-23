"""
Simple implementation of the Level 1 DOM.
"""

def parse(file: str | SupportsRead[ReadableBuffer | str], parser: XMLReader | None=None, bufsize: int | None=None) -> Document:
  """
  Parse a file into a DOM by filename or file object.
  """
  ...

def parseString(string: str | ReadableBuffer, parser: XMLReader | None=None) -> Document:
  """
  Parse a file into a DOM from a string.
  """
  ...

def getDOMImplementation(features: None=None) -> DOMImplementation:
  """
  Return a suitable DOM implementation. The name is either well-known, the module name of a DOM implementation, or None. If it is not None, imports the corresponding module and returns DOMImplementation object if the import succeeds.
  """
  ...

def getDOMImplementation(features: str | Iterable[tuple[str, str | None]]) -> DOMImplementation | None:
  """
  Return a suitable DOM implementation. The name is either well-known, the module name of a DOM implementation, or None. If it is not None, imports the corresponding module and returns DOMImplementation object if the import succeeds.
  """
  ...

class Node:
  """
  Class giving the NodeType constants.
  """

  parentNode: _NodesWithChildren | Entity | None
  """
  Read `value.parentNode` on a `Node` instance. Handle `None` before using the value.
  """

  ownerDocument: Document | None
  """
  Read `value.ownerDocument` on a `Node` instance. Handle `None` before using the value.
  """

  nextSibling: _NodesThatAreChildren | None
  """
  Read `value.nextSibling` on a `Node` instance. Handle `None` before using the value.
  """

  previousSibling: _NodesThatAreChildren | None
  """
  Read `value.previousSibling` on a `Node` instance. Handle `None` before using the value.
  """

  namespaceURI: str | None
  """
  Read `value.namespaceURI` on a `Node` instance. Handle `None` before using the value.
  """

  prefix: str | None
  """
  Read `value.prefix` on a `Node` instance. Handle `None` before using the value.
  """

  childNodes: (NodeList[_DocumentFragmentChildren] | NodeList[_AttrChildren] | NodeList[_ElementChildren] | NodeList[_DocumentChildren] | NodeList[_EntityChildren] | EmptyNodeList)
  """
  Read `value.childNodes` on a `Node` instance. The annotated type is `(NodeList[_DocumentFragmentChildren] | NodeList[_AttrChildren] | NodeList[_ElementChildren] | NodeList[_DocumentChildren] | NodeList[_EntityChildren] | EmptyNodeList)`.
  """

  nodeType: ClassVar[Literal[1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12]]
  """
  Class attribute. Access it on the class with `xml.dom.minidom.Node.nodeType`.
  """

  nodeName: str | None
  """
  Read `value.nodeName` on a `Node` instance. Handle `None` before using the value.
  """

  nodeValue: str | None
  """
  Read `value.nodeValue` on a `Node` instance. Handle `None` before using the value.
  """

  attributes: NamedNodeMap | None
  """
  Read `value.attributes` on a `Node` instance. Handle `None` before using the value.
  """

  firstChild: _NodesThatAreChildren | None
  """
  First child node, or None.
  """

  lastChild: _NodesThatAreChildren | None
  """
  Last child node, or None.
  """

  localName: str | None
  """
  Namespace-local name of this node.
  """

  def toxml(self, encoding: str, standalone: bool | None=None) -> bytes:
    """
    Return a string or byte string containing the XML represented by the DOM node.
    """
    ...

  def toxml(self, encoding: None=None, standalone: bool | None=None) -> str:
    """
    Return a string or byte string containing the XML represented by the DOM node.
    """
    ...

  def toprettyxml(self, indent: str='\t', newl: str='\n', encoding: None=None, standalone: bool | None=None) -> str:
    """
    Return a pretty-printed version of the document. *indent* specifies the indentation string and defaults to a tabulator; *newl* specifies the string emitted at the end of each line and defaults to `\\n`.
    """
    ...

  def toprettyxml(self, indent: str, newl: str, encoding: str, standalone: bool | None=None) -> bytes:
    """
    Return a pretty-printed version of the document. *indent* specifies the indentation string and defaults to a tabulator; *newl* specifies the string emitted at the end of each line and defaults to `\\n`.
    """
    ...

  def toprettyxml(self, indent: str='\t', newl: str='\n', *, encoding: str, standalone: bool | None=None) -> bytes:
    """
    Return a pretty-printed version of the document. *indent* specifies the indentation string and defaults to a tabulator; *newl* specifies the string emitted at the end of each line and defaults to `\\n`.
    """
    ...

  def hasChildNodes(self) -> bool:
    """
    Returns `bool(self.childNodes)`.
    """
    ...

  def insertBefore(self, newChild: _ChildNodePlusFragmentVar, refChild: _NodesThatAreChildren | None) -> _ChildNodePlusFragmentVar:
    """
    Insert a new child node before an existing child. It must be the case that *refChild* is a child of this node; if not, `NotFoundErr` is raised. *newChild* is returned. If *refChild* is `None`, it inserts *newChild* at the end of the children's list.
    """
    ...

  def appendChild(self, node: _ChildNodePlusFragmentVar) -> _ChildNodePlusFragmentVar:
    """
    Add a new child node to this node at the end of the list of children, returning *newChild*. If the node was already in the tree, it is removed first.
    """
    ...

  def replaceChild(self, newChild: DocumentFragment, oldChild: _ChildNodeVar) -> _ChildNodeVar | DocumentFragment:
    """
    Replace an existing node with a new node. It must be the case that *oldChild* is a child of this node; if not, `NotFoundErr` is raised.
    """
    ...

  def replaceChild(self, newChild: _NodesThatAreChildren, oldChild: _ChildNodeVar) -> _ChildNodeVar | None:
    """
    Replace an existing node with a new node. It must be the case that *oldChild* is a child of this node; if not, `NotFoundErr` is raised.
    """
    ...

  def removeChild(self, oldChild: _ChildNodeVar) -> _ChildNodeVar:
    """
    Remove a child node. *oldChild* must be a child of this node; if not, `NotFoundErr` is raised. *oldChild* is returned on success. If *oldChild* will not be used further, its `xml.dom.minidom.Node.unlink` method should be called.
    """
    ...

  def normalize(self) -> None:
    """
    Join adjacent text nodes so that all stretches of text are stored as single `Text` instances. This simplifies processing text from a DOM tree for many applications.
    """
    ...

  def cloneNode(self, deep: bool) -> Self | None:
    """
    Returns `_clone_node(self, deep, self.ownerDocument or self)`.
    """
    ...

  def isSupported(self, feature: str, version: str | None) -> bool:
    """
    Returns `self.ownerDocument.implementation.hasFeature(feature, version)`.
    """
    ...

  def isSameNode(self, other: Node) -> bool:
    """
    Returns `self is other`.
    """
    ...

  def getInterface(self, feature: str) -> Self | None:
    """
    Read interface from `Node`.
    """
    ...

  def getUserData(self, key: str) -> Any | None:
    """
    Return the data associated with *key* on this node by `Node.setUserData`, or `None`.
    """
    ...

  def setUserData(self, key: str, data: Any, handler: _UserDataHandler) -> Any:
    """
    Associate *data* with *key* on this node and return the data previously associated with *key*, or `None`. If *data* is `None`, the association is removed. *handler* is called when the node is cloned, imported, renamed or deleted; pass `None` if no notification is needed.
    """
    ...

  def unlink(self) -> None:
    """
    Break internal references within the DOM so that it will be garbage collected on versions of Python without cyclic GC.  Even when cyclic GC is available, using this can make large amounts of memory available sooner, so calling this on DOM objects as soon as they are no longer needed is good practice.  This only needs to be called on the `Document` object, but may be called on child nodes to discard children of that node.
    """
    ...

class DocumentFragment(Node):
  """
  Class giving the NodeType constants.
  """

  nodeType: ClassVar[Literal[11]]
  """
  Class attribute. Access it on the class with `xml.dom.minidom.DocumentFragment.nodeType`.
  """

  nodeName: Literal['#document-fragment']
  """
  Read `value.nodeName` on a `DocumentFragment` instance. The annotated type is `Literal['#document-fragment']`.
  """

  nodeValue: None
  """
  Read `value.nodeValue` on a `DocumentFragment` instance. Handle `None` before using the value.
  """

  attributes: None
  """
  Read `value.attributes` on a `DocumentFragment` instance. Handle `None` before using the value.
  """

  parentNode: None
  """
  Read `value.parentNode` on a `DocumentFragment` instance. Handle `None` before using the value.
  """

  nextSibling: None
  """
  Read `value.nextSibling` on a `DocumentFragment` instance. Handle `None` before using the value.
  """

  previousSibling: None
  """
  Read `value.previousSibling` on a `DocumentFragment` instance. Handle `None` before using the value.
  """

  childNodes: NodeList[_DocumentFragmentChildren]
  """
  Read `value.childNodes` on a `DocumentFragment` instance. The annotated type is `NodeList[_DocumentFragmentChildren]`.
  """

  firstChild: _DocumentFragmentChildren | None
  """
  First child node, or None.
  """

  lastChild: _DocumentFragmentChildren | None
  """
  Last child node, or None.
  """

  namespaceURI: None
  """
  Read `value.namespaceURI` on a `DocumentFragment` instance. Handle `None` before using the value.
  """

  prefix: None
  """
  Read `value.prefix` on a `DocumentFragment` instance. Handle `None` before using the value.
  """

  localName: None
  """
  Namespace-local name of this node.
  """

  def insertBefore(self, newChild: _DFChildrenPlusFragment, refChild: _DocumentFragmentChildren | None) -> _DFChildrenPlusFragment:
    """
    Insert a new child node before an existing child. It must be the case that *refChild* is a child of this node; if not, `NotFoundErr` is raised. *newChild* is returned. If *refChild* is `None`, it inserts *newChild* at the end of the children's list.
    """
    ...

  def appendChild(self, node: _DFChildrenPlusFragment) -> _DFChildrenPlusFragment:
    """
    Add a new child node to this node at the end of the list of children, returning *newChild*. If the node was already in the tree, it is removed first.
    """
    ...

  def replaceChild(self, newChild: DocumentFragment, oldChild: _DFChildrenVar) -> _DFChildrenVar | DocumentFragment:
    """
    Replace an existing node with a new node. It must be the case that *oldChild* is a child of this node; if not, `NotFoundErr` is raised.
    """
    ...

  def replaceChild(self, newChild: _DocumentFragmentChildren, oldChild: _DFChildrenVar) -> _DFChildrenVar | None:
    """
    Replace an existing node with a new node. It must be the case that *oldChild* is a child of this node; if not, `NotFoundErr` is raised.
    """
    ...

  def removeChild(self, oldChild: _DFChildrenVar) -> _DFChildrenVar:
    """
    Remove a child node. *oldChild* must be a child of this node; if not, `NotFoundErr` is raised. *oldChild* is returned on success. If *oldChild* will not be used further, its `xml.dom.minidom.Node.unlink` method should be called.
    """
    ...

class Attr(Node):
  """
  Class giving the NodeType constants.
  """

  nodeType: ClassVar[Literal[2]]
  """
  Class attribute. Access it on the class with `xml.dom.minidom.Attr.nodeType`.
  """

  nodeName: str
  """
  Read `value.nodeName` on a `Attr` instance. The annotated type is `str`.
  """

  nodeValue: str
  """
  Read `value.nodeValue` on a `Attr` instance. The annotated type is `str`.
  """

  attributes: None
  """
  Read `value.attributes` on a `Attr` instance. Handle `None` before using the value.
  """

  parentNode: None
  """
  Read `value.parentNode` on a `Attr` instance. Handle `None` before using the value.
  """

  nextSibling: None
  """
  Read `value.nextSibling` on a `Attr` instance. Handle `None` before using the value.
  """

  previousSibling: None
  """
  Read `value.previousSibling` on a `Attr` instance. Handle `None` before using the value.
  """

  childNodes: NodeList[_AttrChildren]
  """
  Read `value.childNodes` on a `Attr` instance. The annotated type is `NodeList[_AttrChildren]`.
  """

  firstChild: _AttrChildren | None
  """
  First child node, or None.
  """

  lastChild: _AttrChildren | None
  """
  Last child node, or None.
  """

  namespaceURI: str | None
  """
  Read `value.namespaceURI` on a `Attr` instance. Handle `None` before using the value.
  """

  prefix: str | None
  """
  Read `value.prefix` on a `Attr` instance. Handle `None` before using the value.
  """

  localName: str
  """
  Namespace-local name of this attribute.
  """

  name: str
  """
  Read `value.name` on a `Attr` instance. The annotated type is `str`.
  """

  value: str
  """
  Read `value.value` on a `Attr` instance. The annotated type is `str`.
  """

  specified: bool
  """
  Read `value.specified` on a `Attr` instance. The annotated type is `bool`.
  """

  ownerElement: Element | None
  """
  Read `value.ownerElement` on a `Attr` instance. Handle `None` before using the value.
  """

  def unlink(self) -> None:
    """
    Break internal references within the DOM so that it will be garbage collected on versions of Python without cyclic GC. Even when cyclic GC is available, using this can make large amounts of memory available sooner, so calling this on DOM objects as soon as they are no longer needed is good practice. This only needs to be called on the `Document` object, but may be called on child nodes to discard children of that node.
    """
    ...

  isId: bool
  """
  True if this attribute is an ID.
  """

  schemaType: TypeInfo
  """
  Schema type for this attribute.
  """

  def insertBefore(self, newChild: _AttrChildrenPlusFragment, refChild: _AttrChildren | None) -> _AttrChildrenPlusFragment:
    """
    Requests a change to child nodes. DOM leaf nodes reject this operation with a hierarchy or missing-child error.
    """
    ...

  def appendChild(self, node: _AttrChildrenPlusFragment) -> _AttrChildrenPlusFragment:
    """
    Requests a change to child nodes. DOM leaf nodes reject this operation with a hierarchy or missing-child error.
    """
    ...

  def replaceChild(self, newChild: DocumentFragment, oldChild: _AttrChildrenVar) -> _AttrChildrenVar | DocumentFragment:
    """
    Requests a change to child nodes. DOM leaf nodes reject this operation with a hierarchy or missing-child error.
    """
    ...

  def replaceChild(self, newChild: _AttrChildren, oldChild: _AttrChildrenVar) -> _AttrChildrenVar | None:
    """
    Requests a change to child nodes. DOM leaf nodes reject this operation with a hierarchy or missing-child error.
    """
    ...

  def removeChild(self, oldChild: _AttrChildrenVar) -> _AttrChildrenVar:
    """
    Requests a change to child nodes. DOM leaf nodes reject this operation with a hierarchy or missing-child error.
    """
    ...

class NamedNodeMap:
  """
  The attribute list is a transient interface to the underlying dictionaries. Mutations here will change the underlying element's dictionary.
  """

  length: int
  """
  Number of nodes in the NamedNodeMap.
  """

  def item(self, index: int) -> Node | None:
    """
    Return an attribute with a particular index. The order you get the attributes in is arbitrary but will be consistent for the life of a DOM. Each item is an attribute node. Get its value with the `Attr.value` attribute.
    """
    ...

  def items(self) -> list[tuple[str, str]]:
    """
    Items using `NamedNodeMap`. The result is returned as `list[tuple[str, str]]`.
    """
    ...

  def itemsNS(self) -> list[tuple[_NSName, str]]:
    """
    Items nanoseconds using `NamedNodeMap`. The result is returned as `list[tuple[_NSName, str]]`.
    """
    ...

  def keys(self) -> dict_keys[str, Attr]:
    """
    Returns `self._attrs.keys()`.
    """
    ...

  def keysNS(self) -> dict_keys[_NSName, Attr]:
    """
    Returns `self._attrsNS.keys()`.
    """
    ...

  def values(self) -> dict_values[str, Attr]:
    """
    Returns `self._attrs.values()`.
    """
    ...

  def get(self, name: str, value: Attr | None=None) -> Attr | None:
    """
    Returns `self._attrs.get(name, value)`.
    """
    ...

  def getNamedItem(self, name: str) -> Attr | None:
    """
    Return the node with the given `Attr.name`, or `None` if there is no such node.
    """
    ...

  def getNamedItemNS(self, namespaceURI: str | None, localName: str) -> Attr | None:
    """
    Return the node with the given namespace URI and local name, or `None` if there is no such node.
    """
    ...

  def removeNamedItem(self, name: str) -> Attr:
    """
    Remove and return the node with the given `Attr.name`. Raise `NotFoundErr` if there is no such node.
    """
    ...

  def removeNamedItemNS(self, namespaceURI: str | None, localName: str) -> Attr:
    """
    Remove and return the node with the given namespace URI and local name. Raise `NotFoundErr` if there is no such node.
    """
    ...

  def setNamedItem(self, node: Attr) -> Attr | None:
    """
    Add *node* to the map, using its `Attr.name` as the key. Return the node which it replaces, or `None` if it replaces no node.
    """
    ...

  def setNamedItemNS(self, node: Attr) -> Attr | None:
    """
    Returns `self.setNamedItem(node)`.
    """
    ...

AttributeList: NamedNodeMap
"""
Declared as `AttributeList = NamedNodeMap`.
"""

class TypeInfo:
  """
  Represents type info in `xml.dom.minidom`. Returned by `minidom.ElementInfo.getAttributeType()` and `minidom.ElementInfo.getAttributeTypeNS()`.
  """

  namespace: str | None
  """
  Read `value.namespace` on a `TypeInfo` instance. Handle `None` before using the value.
  """

  name: str | None
  """
  Read `value.name` on a `TypeInfo` instance. Handle `None` before using the value.
  """

class Element(Node):
  """
  Class giving the NodeType constants.
  """

  nodeType: ClassVar[Literal[1]]
  """
  Class attribute. Access it on the class with `xml.dom.minidom.Element.nodeType`.
  """

  nodeName: str
  """
  Read `value.nodeName` on a `Element` instance. The annotated type is `str`.
  """

  nodeValue: None
  """
  Read `value.nodeValue` on a `Element` instance. Handle `None` before using the value.
  """

  attributes: NamedNodeMap
  """
  NamedNodeMap of attributes on the element.
  """

  parentNode: Document | Element | DocumentFragment | None
  """
  Read `value.parentNode` on a `Element` instance. Handle `None` before using the value.
  """

  nextSibling: _DocumentChildren | _ElementChildren | _DocumentFragmentChildren | None
  """
  Read `value.nextSibling` on a `Element` instance. Handle `None` before using the value.
  """

  previousSibling: _DocumentChildren | _ElementChildren | _DocumentFragmentChildren | None
  """
  Read `value.previousSibling` on a `Element` instance. Handle `None` before using the value.
  """

  childNodes: NodeList[_ElementChildren]
  """
  Read `value.childNodes` on a `Element` instance. The annotated type is `NodeList[_ElementChildren]`.
  """

  firstChild: _ElementChildren | None
  """
  First child node, or None.
  """

  lastChild: _ElementChildren | None
  """
  Last child node, or None.
  """

  namespaceURI: str | None
  """
  Read `value.namespaceURI` on a `Element` instance. Handle `None` before using the value.
  """

  prefix: str | None
  """
  Read `value.prefix` on a `Element` instance. Handle `None` before using the value.
  """

  localName: str
  """
  Namespace-local name of this element.
  """

  schemaType: TypeInfo
  """
  Read `value.schemaType` on a `Element` instance. The annotated type is `TypeInfo`.
  """

  tagName: str
  """
  Read `value.tagName` on a `Element` instance. The annotated type is `str`.
  """

  def unlink(self) -> None:
    """
    Break internal references within the DOM so that it will be garbage collected on versions of Python without cyclic GC. Even when cyclic GC is available, using this can make large amounts of memory available sooner, so calling this on DOM objects as soon as they are no longer needed is good practice. This only needs to be called on the `Document` object, but may be called on child nodes to discard children of that node.
    """
    ...

  def getAttribute(self, attname: str) -> str:
    """
    Returns the value of the specified attribute.
    """
    ...

  def getAttributeNS(self, namespaceURI: str | None, localName: str) -> str:
    """
    Return the value of the attribute named by *namespaceURI* and *localName* as a string. If no such attribute exists, an empty string is returned, as if the attribute had no value.
    """
    ...

  def setAttribute(self, attname: str, value: str) -> None:
    """
    Set an attribute value from a string.
    """
    ...

  def setAttributeNS(self, namespaceURI: str | None, qualifiedName: str, value: str) -> None:
    """
    Set an attribute value from a string, given a *namespaceURI* and a *qname*. Note that a qname is the whole attribute name. This is different than above.
    """
    ...

  def getAttributeNode(self, attrname: str) -> Attr | None:
    """
    Return the `Attr` node for the attribute named by *attrname*.
    """
    ...

  def getAttributeNodeNS(self, namespaceURI: str | None, localName: str) -> Attr | None:
    """
    Return an attribute value as a node, given a *namespaceURI* and *localName*.
    """
    ...

  def setAttributeNode(self, attr: Attr) -> Attr | None:
    """
    Add a new attribute node to the element, replacing an existing attribute if necessary if the `Attr.name` attribute matches. If a replacement occurs, the old attribute node will be returned. If *newAttr* is already in use, `InuseAttributeErr` will be raised.
    """
    ...

  setAttributeNodeNS: setAttributeNode
  """
  Declared as `setAttributeNodeNS = setAttributeNode`.
  """

  def removeAttribute(self, name: str) -> None:
    """
    Remove an attribute by name.
    """
    ...

  def removeAttributeNS(self, namespaceURI: str | None, localName: str) -> None:
    """
    Remove an attribute by name. Note that it uses a localName, not a qname.
    """
    ...

  def removeAttributeNode(self, node: Attr) -> Attr:
    """
    Remove and return *oldAttr* from the attribute list, if present. If *oldAttr* is not present, `NotFoundErr` is raised.
    """
    ...

  removeAttributeNodeNS: removeAttributeNode
  """
  Declared as `removeAttributeNodeNS = removeAttributeNode`.
  """

  def hasAttribute(self, name: str) -> bool:
    """
    Checks whether the element has an attribute with the specified name.
    """
    ...

  def hasAttributeNS(self, namespaceURI: str | None, localName: str) -> bool:
    """
    Return `True` if the element has an attribute named by *namespaceURI* and *localName*.
    """
    ...

  def getElementsByTagName(self, name: str) -> NodeList[Element]:
    """
    Returns all descendant elements with the given tag name.
    """
    ...

  def getElementsByTagNameNS(self, namespaceURI: str | None, localName: str) -> NodeList[Element]:
    """
    Returns `_get_elements_by_tagName_ns_helper(self, namespaceURI, localName, NodeList())`.
    """
    ...

  def writexml(self, writer: SupportsWrite[str], indent: str='', addindent: str='', newl: str='') -> None:
    """
    Write an XML element to a file-like object
    """
    ...

  def hasAttributes(self) -> bool:
    """
    Return `True` if the node has any attributes.
    """
    ...

  def setIdAttribute(self, name: str) -> None:
    """
    Declare that the attribute *name* is of type ID, so that the element is found by `Document.getElementById`. Raise `NotFoundErr` if the element has no such attribute.
    """
    ...

  def setIdAttributeNS(self, namespaceURI: str | None, localName: str) -> None:
    """
    The same as `Element.setIdAttribute`, but for an attribute specified by its namespace URI and local name.
    """
    ...

  def setIdAttributeNode(self, idAttr: Attr) -> None:
    """
    The same as `Element.setIdAttribute`, but for an already retrieved attribute node.
    """
    ...

  def insertBefore(self, newChild: _ElementChildrenPlusFragment, refChild: _ElementChildren | None) -> _ElementChildrenPlusFragment:
    """
    Insert a new child node before an existing child. It must be the case that *refChild* is a child of this node; if not, `NotFoundErr` is raised. *newChild* is returned. If *refChild* is `None`, it inserts *newChild* at the end of the children's list.
    """
    ...

  def appendChild(self, node: _ElementChildrenPlusFragment) -> _ElementChildrenPlusFragment:
    """
    Add a new child node to this node at the end of the list of children, returning *newChild*. If the node was already in the tree, it is removed first.
    """
    ...

  def replaceChild(self, newChild: DocumentFragment, oldChild: _ElementChildrenVar) -> _ElementChildrenVar | DocumentFragment:
    """
    Replace an existing node with a new node. It must be the case that *oldChild* is a child of this node; if not, `NotFoundErr` is raised.
    """
    ...

  def replaceChild(self, newChild: _ElementChildren, oldChild: _ElementChildrenVar) -> _ElementChildrenVar | None:
    """
    Replace an existing node with a new node. It must be the case that *oldChild* is a child of this node; if not, `NotFoundErr` is raised.
    """
    ...

  def removeChild(self, oldChild: _ElementChildrenVar) -> _ElementChildrenVar:
    """
    Remove a child node. *oldChild* must be a child of this node; if not, `NotFoundErr` is raised. *oldChild* is returned on success. If *oldChild* will not be used further, its `xml.dom.minidom.Node.unlink` method should be called.
    """
    ...

class Childless:
  """
  Mixin that makes childless-ness easy to implement and avoids the complexity of the Node methods that deal with children.
  """

  attributes: None
  """
  Read `value.attributes` on a `Childless` instance. Handle `None` before using the value.
  """

  childNodes: EmptyNodeList
  """
  Read `value.childNodes` on a `Childless` instance. The annotated type is `EmptyNodeList`.
  """

  firstChild: None
  """
  The first child of the node, if there are any, or `None`. This is a read-only attribute.
  """

  lastChild: None
  """
  The last child of the node, if there are any, or `None`. This is a read-only attribute.
  """

  def appendChild(self, node: _NodesThatAreChildren | DocumentFragment) -> NoReturn:
    """
    Add a new child node to this node at the end of the list of children, returning *newChild*. If the node was already in the tree, it is removed first.
    """
    ...

  def hasChildNodes(self) -> Literal[False]:
    """
    Return `True` if the node has any child nodes.
    """
    ...

  def insertBefore(self, newChild: _NodesThatAreChildren | DocumentFragment, refChild: _NodesThatAreChildren | None) -> NoReturn:
    """
    Insert a new child node before an existing child. It must be the case that *refChild* is a child of this node; if not, `NotFoundErr` is raised. *newChild* is returned. If *refChild* is `None`, it inserts *newChild* at the end of the children's list.
    """
    ...

  def removeChild(self, oldChild: _NodesThatAreChildren) -> NoReturn:
    """
    Remove a child node. *oldChild* must be a child of this node; if not, `NotFoundErr` is raised. *oldChild* is returned on success. If *oldChild* will not be used further, its `xml.dom.minidom.Node.unlink` method should be called.
    """
    ...

  def normalize(self) -> None:
    """
    Join adjacent text nodes so that all stretches of text are stored as single `Text` instances. This simplifies processing text from a DOM tree for many applications.
    """
    ...

  def replaceChild(self, newChild: _NodesThatAreChildren | DocumentFragment, oldChild: _NodesThatAreChildren) -> NoReturn:
    """
    Replace an existing node with a new node. It must be the case that *oldChild* is a child of this node; if not, `NotFoundErr` is raised.
    """
    ...

class ProcessingInstruction(Childless, Node):
  """
  Mixin that makes childless-ness easy to implement and avoids the complexity of the Node methods that deal with children.
  """

  nodeType: ClassVar[Literal[7]]
  """
  Class attribute. Access it on the class with `xml.dom.minidom.ProcessingInstruction.nodeType`.
  """

  nodeName: str
  """
  Read `value.nodeName` on a `ProcessingInstruction` instance. The annotated type is `str`.
  """

  nodeValue: str
  """
  Read `value.nodeValue` on a `ProcessingInstruction` instance. The annotated type is `str`.
  """

  attributes: None
  """
  Read `value.attributes` on a `ProcessingInstruction` instance. Handle `None` before using the value.
  """

  parentNode: Document | Element | DocumentFragment | None
  """
  Read `value.parentNode` on a `ProcessingInstruction` instance. Handle `None` before using the value.
  """

  nextSibling: _DocumentChildren | _ElementChildren | _DocumentFragmentChildren | None
  """
  Read `value.nextSibling` on a `ProcessingInstruction` instance. Handle `None` before using the value.
  """

  previousSibling: _DocumentChildren | _ElementChildren | _DocumentFragmentChildren | None
  """
  Read `value.previousSibling` on a `ProcessingInstruction` instance. Handle `None` before using the value.
  """

  childNodes: EmptyNodeList
  """
  Read `value.childNodes` on a `ProcessingInstruction` instance. The annotated type is `EmptyNodeList`.
  """

  firstChild: None
  """
  The first child of the node, if there are any, or `None`. This is a read-only attribute.
  """

  lastChild: None
  """
  The last child of the node, if there are any, or `None`. This is a read-only attribute.
  """

  namespaceURI: None
  """
  Read `value.namespaceURI` on a `ProcessingInstruction` instance. Handle `None` before using the value.
  """

  prefix: None
  """
  Read `value.prefix` on a `ProcessingInstruction` instance. Handle `None` before using the value.
  """

  localName: None
  """
  Namespace-local name of this node.
  """

  target: str
  """
  Read `value.target` on a `ProcessingInstruction` instance. The annotated type is `str`.
  """

  data: str
  """
  Read `value.data` on a `ProcessingInstruction` instance. The annotated type is `str`.
  """

  def writexml(self, writer: SupportsWrite[str], indent: str='', addindent: str='', newl: str='') -> None:
    """
    Write an XML element to a file-like object
    """
    ...

class CharacterData(Childless, Node):
  """
  Mixin that makes childless-ness easy to implement and avoids the complexity of the Node methods that deal with children.
  """

  nodeValue: str
  """
  Read `value.nodeValue` on a `CharacterData` instance. The annotated type is `str`.
  """

  attributes: None
  """
  Read `value.attributes` on a `CharacterData` instance. Handle `None` before using the value.
  """

  childNodes: EmptyNodeList
  """
  Read `value.childNodes` on a `CharacterData` instance. The annotated type is `EmptyNodeList`.
  """

  nextSibling: _NodesThatAreChildren | None
  """
  Read `value.nextSibling` on a `CharacterData` instance. Handle `None` before using the value.
  """

  previousSibling: _NodesThatAreChildren | None
  """
  Read `value.previousSibling` on a `CharacterData` instance. Handle `None` before using the value.
  """

  localName: None
  """
  Namespace-local name of this node.
  """

  ownerDocument: Document | None
  """
  Read `value.ownerDocument` on a `CharacterData` instance. Handle `None` before using the value.
  """

  data: str
  """
  Read `value.data` on a `CharacterData` instance. The annotated type is `str`.
  """

  length: int
  """
  Length of the string data.
  """

  def substringData(self, offset: int, count: int) -> str:
    """
    Return the substring of `CharacterData.data` of *count* characters starting at *offset*.
    """
    ...

  def appendData(self, arg: str) -> None:
    """
    Append the string *arg* to `CharacterData.data`.
    """
    ...

  def insertData(self, offset: int, arg: str) -> None:
    """
    Insert the string *arg* into `CharacterData.data` at *offset*.
    """
    ...

  def deleteData(self, offset: int, count: int) -> None:
    """
    Remove *count* characters from `CharacterData.data` starting at *offset*.
    """
    ...

  def replaceData(self, offset: int, count: int, arg: str) -> None:
    """
    Replace *count* characters of `CharacterData.data` starting at *offset* with the string *arg*.
    """
    ...

class Text(CharacterData):
  """
  Mixin that makes childless-ness easy to implement and avoids the complexity of the Node methods that deal with children.
  """

  nodeType: ClassVar[Literal[3]]
  """
  Class attribute. Access it on the class with `xml.dom.minidom.Text.nodeType`.
  """

  nodeName: Literal['#text']
  """
  Read `value.nodeName` on a `Text` instance. The annotated type is `Literal['#text']`.
  """

  nodeValue: str
  """
  Read `value.nodeValue` on a `Text` instance. The annotated type is `str`.
  """

  attributes: None
  """
  Read `value.attributes` on a `Text` instance. Handle `None` before using the value.
  """

  parentNode: Attr | Element | DocumentFragment | None
  """
  Read `value.parentNode` on a `Text` instance. Handle `None` before using the value.
  """

  nextSibling: _DocumentFragmentChildren | _ElementChildren | _AttrChildren | None
  """
  Read `value.nextSibling` on a `Text` instance. Handle `None` before using the value.
  """

  previousSibling: _DocumentFragmentChildren | _ElementChildren | _AttrChildren | None
  """
  Read `value.previousSibling` on a `Text` instance. Handle `None` before using the value.
  """

  childNodes: EmptyNodeList
  """
  Read `value.childNodes` on a `Text` instance. The annotated type is `EmptyNodeList`.
  """

  firstChild: None
  """
  The first child of the node, if there are any, or `None`. This is a read-only attribute.
  """

  lastChild: None
  """
  The last child of the node, if there are any, or `None`. This is a read-only attribute.
  """

  namespaceURI: None
  """
  Read `value.namespaceURI` on a `Text` instance. Handle `None` before using the value.
  """

  prefix: None
  """
  Read `value.prefix` on a `Text` instance. Handle `None` before using the value.
  """

  localName: None
  """
  Namespace-local name of this node.
  """

  data: str
  """
  Read `value.data` on a `Text` instance. The annotated type is `str`.
  """

  def splitText(self, offset: int) -> Text:
    """
    Split this node into two nodes at *offset*, keeping the first part in this node and returning a new sibling node with the rest.
    """
    ...

  def writexml(self, writer: SupportsWrite[str], indent: str='', addindent: str='', newl: str='') -> None:
    """
    Write an XML element to a file-like object
    """
    ...

  def replaceWholeText(self, content: str) -> Self | None:
    """
    Replace the text of all `Text` nodes logically adjacent to this node with *content*, removing the other nodes. Return this node, or `None` if *content* is empty.
    """
    ...

  isWhitespaceInElementContent: bool
  """
  True iff this text node contains only whitespace and is in element content.
  """

  wholeText: str
  """
  The text of all logically-adjacent text nodes.
  """

class Comment(CharacterData):
  """
  Mixin that makes childless-ness easy to implement and avoids the complexity of the Node methods that deal with children.
  """

  nodeType: ClassVar[Literal[8]]
  """
  Class attribute. Access it on the class with `xml.dom.minidom.Comment.nodeType`.
  """

  nodeName: Literal['#comment']
  """
  Read `value.nodeName` on a `Comment` instance. The annotated type is `Literal['#comment']`.
  """

  nodeValue: str
  """
  Read `value.nodeValue` on a `Comment` instance. The annotated type is `str`.
  """

  attributes: None
  """
  Read `value.attributes` on a `Comment` instance. Handle `None` before using the value.
  """

  parentNode: Document | Element | DocumentFragment | None
  """
  Read `value.parentNode` on a `Comment` instance. Handle `None` before using the value.
  """

  nextSibling: _DocumentChildren | _ElementChildren | _DocumentFragmentChildren | None
  """
  Read `value.nextSibling` on a `Comment` instance. Handle `None` before using the value.
  """

  previousSibling: _DocumentChildren | _ElementChildren | _DocumentFragmentChildren | None
  """
  Read `value.previousSibling` on a `Comment` instance. Handle `None` before using the value.
  """

  childNodes: EmptyNodeList
  """
  Read `value.childNodes` on a `Comment` instance. The annotated type is `EmptyNodeList`.
  """

  firstChild: None
  """
  The first child of the node, if there are any, or `None`. This is a read-only attribute.
  """

  lastChild: None
  """
  The last child of the node, if there are any, or `None`. This is a read-only attribute.
  """

  namespaceURI: None
  """
  Read `value.namespaceURI` on a `Comment` instance. Handle `None` before using the value.
  """

  prefix: None
  """
  Read `value.prefix` on a `Comment` instance. Handle `None` before using the value.
  """

  localName: None
  """
  Namespace-local name of this node.
  """

  def writexml(self, writer: SupportsWrite[str], indent: str='', addindent: str='', newl: str='') -> None:
    """
    Write an XML element to a file-like object
    """
    ...

class CDATASection(Text):
  """
  Mixin that makes childless-ness easy to implement and avoids the complexity of the Node methods that deal with children.
  """

  nodeType: ClassVar[Literal[4]]
  """
  Class attribute. Access it on the class with `xml.dom.minidom.CDATASection.nodeType`.
  """

  nodeName: Literal['#cdata-section']
  """
  Read `value.nodeName` on a `CDATASection` instance. The annotated type is `Literal['#cdata-section']`.
  """

  nodeValue: str
  """
  Read `value.nodeValue` on a `CDATASection` instance. The annotated type is `str`.
  """

  attributes: None
  """
  Read `value.attributes` on a `CDATASection` instance. Handle `None` before using the value.
  """

  parentNode: Element | DocumentFragment | None
  """
  Read `value.parentNode` on a `CDATASection` instance. Handle `None` before using the value.
  """

  nextSibling: _DocumentFragmentChildren | _ElementChildren | None
  """
  Read `value.nextSibling` on a `CDATASection` instance. Handle `None` before using the value.
  """

  previousSibling: _DocumentFragmentChildren | _ElementChildren | None
  """
  Read `value.previousSibling` on a `CDATASection` instance. Handle `None` before using the value.
  """

  def writexml(self, writer: SupportsWrite[str], indent: str='', addindent: str='', newl: str='') -> None:
    """
    Write an XML element to a file-like object
    """
    ...

class ReadOnlySequentialNamedNodeMap:
  """
  Represents read only sequential named node map in `xml.dom.minidom`. Use `getNamedItem`, `getNamedItemNS`, `item` and `removeNamedItem` to work with an instance.
  """

  def getNamedItem(self, name: str) -> _N | None:
    """
    Return the node with the given `Attr.name`, or `None` if there is no such node.
    """
    ...

  def getNamedItemNS(self, namespaceURI: str | None, localName: str) -> _N | None:
    """
    Return the node with the given namespace URI and local name, or `None` if there is no such node.
    """
    ...

  def item(self, index: int) -> _N | None:
    """
    Return the *i*'th item from the sequence, or `None` if *i* is out of range. Negative indices are not supported.
    """
    ...

  def removeNamedItem(self, name: str) -> NoReturn:
    """
    Remove and return the node with the given `Attr.name`. Raise `NotFoundErr` if there is no such node.
    """
    ...

  def removeNamedItemNS(self, namespaceURI: str | None, localName: str) -> NoReturn:
    """
    Remove and return the node with the given namespace URI and local name. Raise `NotFoundErr` if there is no such node.
    """
    ...

  def setNamedItem(self, node: Node) -> NoReturn:
    """
    Add *node* to the map, using its `Attr.name` as the key. Return the node which it replaces, or `None` if it replaces no node.
    """
    ...

  def setNamedItemNS(self, node: Node) -> NoReturn:
    """
    Add *node* to the map, using its namespace URI and local name as the key. Return the node which it replaces, or `None` if it replaces no node.
    """
    ...

  length: int
  """
  Number of entries in the NamedNodeMap.
  """

class Identified:
  """
  Mix-in class that supports the publicId and systemId attributes.
  """

  publicId: str | None
  """
  Read `value.publicId` on a `Identified` instance. Handle `None` before using the value.
  """

  systemId: str | None
  """
  Read `value.systemId` on a `Identified` instance. Handle `None` before using the value.
  """

class DocumentType(Identified, Childless, Node):
  """
  Mix-in class that supports the publicId and systemId attributes.
  """

  nodeType: ClassVar[Literal[10]]
  """
  Class attribute. Access it on the class with `xml.dom.minidom.DocumentType.nodeType`.
  """

  nodeName: str | None
  """
  Read `value.nodeName` on a `DocumentType` instance. Handle `None` before using the value.
  """

  nodeValue: None
  """
  Read `value.nodeValue` on a `DocumentType` instance. Handle `None` before using the value.
  """

  attributes: None
  """
  Read `value.attributes` on a `DocumentType` instance. Handle `None` before using the value.
  """

  parentNode: Document | None
  """
  Read `value.parentNode` on a `DocumentType` instance. Handle `None` before using the value.
  """

  nextSibling: _DocumentChildren | None
  """
  Read `value.nextSibling` on a `DocumentType` instance. Handle `None` before using the value.
  """

  previousSibling: _DocumentChildren | None
  """
  Read `value.previousSibling` on a `DocumentType` instance. Handle `None` before using the value.
  """

  childNodes: EmptyNodeList
  """
  Read `value.childNodes` on a `DocumentType` instance. The annotated type is `EmptyNodeList`.
  """

  firstChild: None
  """
  The first child of the node, if there are any, or `None`. This is a read-only attribute.
  """

  lastChild: None
  """
  The last child of the node, if there are any, or `None`. This is a read-only attribute.
  """

  namespaceURI: None
  """
  Read `value.namespaceURI` on a `DocumentType` instance. Handle `None` before using the value.
  """

  prefix: None
  """
  Read `value.prefix` on a `DocumentType` instance. Handle `None` before using the value.
  """

  localName: None
  """
  Namespace-local name of this node.
  """

  name: str | None
  """
  Read `value.name` on a `DocumentType` instance. Handle `None` before using the value.
  """

  internalSubset: str | None
  """
  Read `value.internalSubset` on a `DocumentType` instance. Handle `None` before using the value.
  """

  entities: ReadOnlySequentialNamedNodeMap[Entity]
  """
  Read `value.entities` on a `DocumentType` instance. The annotated type is `ReadOnlySequentialNamedNodeMap[Entity]`.
  """

  notations: ReadOnlySequentialNamedNodeMap[Notation]
  """
  Read `value.notations` on a `DocumentType` instance. The annotated type is `ReadOnlySequentialNamedNodeMap[Notation]`.
  """

  def cloneNode(self, deep: bool) -> DocumentType | None:
    """
    Clone this node. Setting *deep* means to clone all child nodes as well. This returns the clone.
    """
    ...

  def writexml(self, writer: SupportsWrite[str], indent: str='', addindent: str='', newl: str='') -> None:
    """
    Write an XML element to a file-like object
    """
    ...

class Entity(Identified, Node):
  """
  Mix-in class that supports the publicId and systemId attributes.
  """

  nodeType: ClassVar[Literal[6]]
  """
  Class attribute. Access it on the class with `xml.dom.minidom.Entity.nodeType`.
  """

  nodeName: str
  """
  Read `value.nodeName` on a `Entity` instance. The annotated type is `str`.
  """

  nodeValue: None
  """
  Read `value.nodeValue` on a `Entity` instance. Handle `None` before using the value.
  """

  attributes: None
  """
  Read `value.attributes` on a `Entity` instance. Handle `None` before using the value.
  """

  parentNode: None
  """
  Read `value.parentNode` on a `Entity` instance. Handle `None` before using the value.
  """

  nextSibling: None
  """
  Read `value.nextSibling` on a `Entity` instance. Handle `None` before using the value.
  """

  previousSibling: None
  """
  Read `value.previousSibling` on a `Entity` instance. Handle `None` before using the value.
  """

  childNodes: NodeList[_EntityChildren]
  """
  Read `value.childNodes` on a `Entity` instance. The annotated type is `NodeList[_EntityChildren]`.
  """

  firstChild: _EntityChildren | None
  """
  First child node, or None.
  """

  lastChild: _EntityChildren | None
  """
  Last child node, or None.
  """

  namespaceURI: None
  """
  Read `value.namespaceURI` on a `Entity` instance. Handle `None` before using the value.
  """

  prefix: None
  """
  Read `value.prefix` on a `Entity` instance. Handle `None` before using the value.
  """

  localName: None
  """
  Namespace-local name of this node.
  """

  actualEncoding: str | None
  """
  Read `value.actualEncoding` on a `Entity` instance. Handle `None` before using the value.
  """

  encoding: str | None
  """
  Read `value.encoding` on a `Entity` instance. Handle `None` before using the value.
  """

  version: str | None
  """
  Read `value.version` on a `Entity` instance. Handle `None` before using the value.
  """

  notationName: str | None
  """
  Read `value.notationName` on a `Entity` instance. Handle `None` before using the value.
  """

  def appendChild(self, newChild: _EntityChildren) -> NoReturn:
    """
    Add a new child node to this node at the end of the list of children, returning *newChild*. If the node was already in the tree, it is removed first.
    """
    ...

  def insertBefore(self, newChild: _EntityChildren, refChild: _EntityChildren | None) -> NoReturn:
    """
    Insert a new child node before an existing child. It must be the case that *refChild* is a child of this node; if not, `NotFoundErr` is raised. *newChild* is returned. If *refChild* is `None`, it inserts *newChild* at the end of the children's list.
    """
    ...

  def removeChild(self, oldChild: _EntityChildren) -> NoReturn:
    """
    Remove a child node. *oldChild* must be a child of this node; if not, `NotFoundErr` is raised. *oldChild* is returned on success. If *oldChild* will not be used further, its `xml.dom.minidom.Node.unlink` method should be called.
    """
    ...

  def replaceChild(self, newChild: _EntityChildren, oldChild: _EntityChildren) -> NoReturn:
    """
    Replace an existing node with a new node. It must be the case that *oldChild* is a child of this node; if not, `NotFoundErr` is raised.
    """
    ...

class Notation(Identified, Childless, Node):
  """
  Mix-in class that supports the publicId and systemId attributes.
  """

  nodeType: ClassVar[Literal[12]]
  """
  Class attribute. Access it on the class with `xml.dom.minidom.Notation.nodeType`.
  """

  nodeName: str
  """
  Read `value.nodeName` on a `Notation` instance. The annotated type is `str`.
  """

  nodeValue: None
  """
  Read `value.nodeValue` on a `Notation` instance. Handle `None` before using the value.
  """

  attributes: None
  """
  Read `value.attributes` on a `Notation` instance. Handle `None` before using the value.
  """

  parentNode: DocumentFragment | None
  """
  Read `value.parentNode` on a `Notation` instance. Handle `None` before using the value.
  """

  nextSibling: _DocumentFragmentChildren | None
  """
  Read `value.nextSibling` on a `Notation` instance. Handle `None` before using the value.
  """

  previousSibling: _DocumentFragmentChildren | None
  """
  Read `value.previousSibling` on a `Notation` instance. Handle `None` before using the value.
  """

  childNodes: EmptyNodeList
  """
  Read `value.childNodes` on a `Notation` instance. The annotated type is `EmptyNodeList`.
  """

  firstChild: None
  """
  The first child of the node, if there are any, or `None`. This is a read-only attribute.
  """

  lastChild: None
  """
  The last child of the node, if there are any, or `None`. This is a read-only attribute.
  """

  namespaceURI: None
  """
  Read `value.namespaceURI` on a `Notation` instance. Handle `None` before using the value.
  """

  prefix: None
  """
  Read `value.prefix` on a `Notation` instance. Handle `None` before using the value.
  """

  localName: None
  """
  Namespace-local name of this node.
  """

class DOMImplementation(DOMImplementationLS):
  """
  Extends `DOMImplementationLS` for DOM implementation. Pass to `domreg.registerDOMImplementation()`.
  """

  def hasFeature(self, feature: str, version: str | None) -> bool:
    """
    Return `True` if the feature identified by the pair of strings *feature* and *version* is implemented.
    """
    ...

  def createDocument(self, namespaceURI: str | None, qualifiedName: str | None, doctype: DocumentType | None) -> Document:
    """
    Return a new `Document` object (the root of the DOM), with a child `Element` object having the given *namespaceUri* and *qualifiedName*. The *doctype* must be a `DocumentType` object created by `createDocumentType`, or `None`. In the Python DOM API, the first two arguments can also be `None` in order to indicate that no `Element` child is to be created.
    """
    ...

  def createDocumentType(self, qualifiedName: str | None, publicId: str | None, systemId: str | None) -> DocumentType:
    """
    Return a new `DocumentType` object that encapsulates the given *qualifiedName*, *publicId*, and *systemId* strings, representing the information contained in an XML document type declaration.
    """
    ...

  def getInterface(self, feature: str) -> Self | None:
    """
    Read interface from `DOMImplementation`.
    """
    ...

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
    Read attribute type nanoseconds from `ElementInfo`.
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

  def isIdNS(self, namespaceURI: str | None, localName: str) -> bool:
    """
    Returns true iff the identified attribute is a DTD-style ID.
    """
    ...

class Document(Node, DocumentLS):
  """
  Class giving the NodeType constants.
  """

  nodeType: ClassVar[Literal[9]]
  """
  Class attribute. Access it on the class with `xml.dom.minidom.Document.nodeType`.
  """

  nodeName: Literal['#document']
  """
  Read `value.nodeName` on a `Document` instance. The annotated type is `Literal['#document']`.
  """

  nodeValue: None
  """
  Read `value.nodeValue` on a `Document` instance. Handle `None` before using the value.
  """

  attributes: None
  """
  Read `value.attributes` on a `Document` instance. Handle `None` before using the value.
  """

  parentNode: None
  """
  Read `value.parentNode` on a `Document` instance. Handle `None` before using the value.
  """

  previousSibling: None
  """
  Read `value.previousSibling` on a `Document` instance. Handle `None` before using the value.
  """

  nextSibling: None
  """
  Read `value.nextSibling` on a `Document` instance. Handle `None` before using the value.
  """

  childNodes: NodeList[_DocumentChildren]
  """
  Read `value.childNodes` on a `Document` instance. The annotated type is `NodeList[_DocumentChildren]`.
  """

  firstChild: _DocumentChildren | None
  """
  First child node, or None.
  """

  lastChild: _DocumentChildren | None
  """
  Last child node, or None.
  """

  namespaceURI: None
  """
  Read `value.namespaceURI` on a `Document` instance. Handle `None` before using the value.
  """

  prefix: None
  """
  Read `value.prefix` on a `Document` instance. Handle `None` before using the value.
  """

  localName: None
  """
  Namespace-local name of this node.
  """

  implementation: DOMImplementation
  """
  Read `value.implementation` on a `Document` instance. The annotated type is `DOMImplementation`.
  """

  actualEncoding: str | None
  """
  Read `value.actualEncoding` on a `Document` instance. Handle `None` before using the value.
  """

  encoding: str | None
  """
  Read `value.encoding` on a `Document` instance. Handle `None` before using the value.
  """

  standalone: bool | None
  """
  Read `value.standalone` on a `Document` instance. Handle `None` before using the value.
  """

  version: str | None
  """
  Read `value.version` on a `Document` instance. Handle `None` before using the value.
  """

  strictErrorChecking: bool
  """
  Read `value.strictErrorChecking` on a `Document` instance. The annotated type is `bool`.
  """

  errorHandler: _DOMErrorHandler | None
  """
  Read `value.errorHandler` on a `Document` instance. Handle `None` before using the value.
  """

  documentURI: str | None
  """
  Read `value.documentURI` on a `Document` instance. Handle `None` before using the value.
  """

  doctype: DocumentType | None
  """
  Read `value.doctype` on a `Document` instance. Handle `None` before using the value.
  """

  documentElement: Element | None
  """
  Read `value.documentElement` on a `Document` instance. Handle `None` before using the value.
  """

  def appendChild(self, node: _DocumentChildrenVar) -> _DocumentChildrenVar:
    """
    Add a new child node to this node at the end of the list of children, returning *newChild*. If the node was already in the tree, it is removed first.
    """
    ...

  def removeChild(self, oldChild: _DocumentChildrenVar) -> _DocumentChildrenVar:
    """
    Remove a child node. *oldChild* must be a child of this node; if not, `NotFoundErr` is raised. *oldChild* is returned on success. If *oldChild* will not be used further, its `xml.dom.minidom.Node.unlink` method should be called.
    """
    ...

  def unlink(self) -> None:
    """
    Break internal references within the DOM so that it will be garbage collected on versions of Python without cyclic GC. Even when cyclic GC is available, using this can make large amounts of memory available sooner, so calling this on DOM objects as soon as they are no longer needed is good practice. This only needs to be called on the `Document` object, but may be called on child nodes to discard children of that node.
    """
    ...

  def cloneNode(self, deep: bool) -> Document | None:
    """
    Clone this node. Setting *deep* means to clone all child nodes as well. This returns the clone.
    """
    ...

  def createDocumentFragment(self) -> DocumentFragment:
    """
    Create and return an empty `DocumentFragment` node.
    """
    ...

  def createElement(self, tagName: str) -> Element:
    """
    Create and return a new element node. The element is not inserted into the document when it is created. You need to explicitly insert it with one of the other methods such as `Node.insertBefore` or `Node.appendChild`.
    """
    ...

  def createTextNode(self, data: str) -> Text:
    """
    Create and return a text node containing the data passed as a parameter. As with the other creation methods, this one does not insert the node into the tree.
    """
    ...

  def createCDATASection(self, data: str) -> CDATASection:
    """
    Create and return a `CDATASection` node containing *data*.
    """
    ...

  def createComment(self, data: str) -> Comment:
    """
    Create and return a comment node containing the data passed as a parameter. As with the other creation methods, this one does not insert the node into the tree.
    """
    ...

  def createProcessingInstruction(self, target: str, data: str) -> ProcessingInstruction:
    """
    Create and return a processing instruction node containing the *target* and *data* passed as parameters. As with the other creation methods, this one does not insert the node into the tree.
    """
    ...

  def createAttribute(self, qName: str) -> Attr:
    """
    Create and return an attribute node. This method does not associate the attribute node with any particular element. You must use `Element.setAttributeNode` on the appropriate `Element` object to use the newly created attribute instance.
    """
    ...

  def createElementNS(self, namespaceURI: str | None, qualifiedName: str) -> Element:
    """
    Create and return a new element with a namespace. The *tagName* may have a prefix. The element is not inserted into the document when it is created. You need to explicitly insert it with one of the other methods such as `Node.insertBefore` or `Node.appendChild`.
    """
    ...

  def createAttributeNS(self, namespaceURI: str | None, qualifiedName: str) -> Attr:
    """
    Create and return an attribute node with a namespace. The *tagName* may have a prefix. This method does not associate the attribute node with any particular element. You must use `Element.setAttributeNode` on the appropriate `Element` object to use the newly created attribute instance.
    """
    ...

  def getElementById(self, id: str) -> Element | None:
    """
    Return the element with the given ID, or `None`. Only attributes declared as being of type ID in the DTD or by `Element.setIdAttribute` are searched.
    """
    ...

  def getElementsByTagName(self, name: str) -> NodeList[Element]:
    """
    Returns all descendant elements with the given tag name.
    """
    ...

  def getElementsByTagNameNS(self, namespaceURI: str | None, localName: str) -> NodeList[Element]:
    """
    Returns `_get_elements_by_tagName_ns_helper(self, namespaceURI, localName, NodeList())`.
    """
    ...

  def isSupported(self, feature: str, version: str | None) -> bool:
    """
    Returns `self.implementation.hasFeature(feature, version)`.
    """
    ...

  def importNode(self, node: _ImportableNodeVar, deep: bool) -> _ImportableNodeVar:
    """
    Return a copy of *importedNode* which belongs to this document. The original node is not removed from its document. If *deep* is true, the descendants of the node are copied too.
    """
    ...

  def writexml(self, writer: SupportsWrite[str], indent: str='', addindent: str='', newl: str='', encoding: str | None=None, standalone: bool | None=None) -> None:
    """
    Write an XML element to a file-like object
    """
    ...

  def renameNode(self, n: Element, namespaceURI: str, name: str) -> Element:
    """
    Rename the element or attribute node *n* and return it. *namespaceURI* is the new namespace URI, or `xml.dom.EMPTY_NAMESPACE` if the node does not belong to a namespace. *name* is the new qualified name.
    """
    ...

  def renameNode(self, n: Attr, namespaceURI: str, name: str) -> Attr:
    """
    Rename the element or attribute node *n* and return it. *namespaceURI* is the new namespace URI, or `xml.dom.EMPTY_NAMESPACE` if the node does not belong to a namespace. *name* is the new qualified name.
    """
    ...

  def renameNode(self, n: Element | Attr, namespaceURI: str, name: str) -> Element | Attr:
    """
    Rename the element or attribute node *n* and return it. *namespaceURI* is the new namespace URI, or `xml.dom.EMPTY_NAMESPACE` if the node does not belong to a namespace. *name* is the new qualified name.
    """
    ...

  def insertBefore(self, newChild: _DocumentChildrenPlusFragment, refChild: _DocumentChildren | None) -> _DocumentChildrenPlusFragment:
    """
    Insert a new child node before an existing child. It must be the case that *refChild* is a child of this node; if not, `NotFoundErr` is raised. *newChild* is returned. If *refChild* is `None`, it inserts *newChild* at the end of the children's list.
    """
    ...

  def replaceChild(self, newChild: DocumentFragment, oldChild: _DocumentChildrenVar) -> _DocumentChildrenVar | DocumentFragment:
    """
    Replace an existing node with a new node. It must be the case that *oldChild* is a child of this node; if not, `NotFoundErr` is raised.
    """
    ...

  def replaceChild(self, newChild: _DocumentChildren, oldChild: _DocumentChildrenVar) -> _DocumentChildrenVar | None:
    """
    Replace an existing node with a new node. It must be the case that *oldChild* is a child of this node; if not, `NotFoundErr` is raised.
    """
    ...
