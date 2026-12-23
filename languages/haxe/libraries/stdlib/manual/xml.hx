/** Cross-platform Xml API. */
class Xml {

  /** XML character data type. */
  static var CData: XmlType = XmlType.CData

  /** XML comment type. */
  static var Comment: XmlType = XmlType.Comment

  /** XML doctype element type. */
  static var DocType: XmlType = XmlType.DocType

  /** XML document type. */
  static var Document: XmlType = XmlType.Document

  /** XML element type. */
  static var Element: XmlType = XmlType.Element

  /** XML parsed character data type. */
  static var PCData: XmlType = XmlType.PCData

  /** XML processing instruction type. */
  static var ProcessingInstruction: XmlType = XmlType.ProcessingInstruction

  /** Creates a node of the given type. */
  static function createCData(data:String): Xml

  /** Creates a node of the given type. */
  static function createComment(data:String): Xml

  /** Creates a node of the given type. */
  static function createDocType(data:String): Xml

  /** Creates a node of the given type. */
  static function createDocument(): Xml

  /** Creates a node of the given type. */
  static function createElement(name:String): Xml

  /** Creates a node of the given type. */
  static function createPCData(data:String): Xml

  /** Creates a node of the given type. */
  static function createProcessingInstruction(data:String): Xml

  /** Parses the String into an Xml document. */
  static function parse(str:String): Xml

  /** Returns the node name of an Element. */
  var nodeName: String

  /** Returns the type of the Xml Node. This should be used before accessing other functions since some might raise an exception if the node type is not correct. */
  var nodeType: XmlType

  /** Returns the node value. Only works if the Xml node is not an Element or a Document. */
  var nodeValue: String

  /** Returns the parent object in the Xml hierarchy. The parent can be null, an Element or a Document. */
  var parent: Xml

  /** Adds a child node to the Document or Element. A child node can only be inside one given parent node, which is indicated by the parent property. If the child is already inside this Document or Element, it will be moved to the last position among the Document or Element's children. If the child node was previously inside a different node, it will be moved to this Document or Element. */
  function addChild(x:Xml): Void

  /** Returns an Iterator on all the attribute names. */
  function attributes(): Iterator<String>

  /** Returns an iterator of all child nodes which are Elements. Only works if the current node is an Element or a Document. */
  function elements(): Iterator<Xml>

  /** Returns an iterator of all child nodes which are Elements with the given nodeName. Only works if the current node is an Element or a Document. */
  function elementsNamed(name:String): Iterator<Xml>

  /** Tells if the Element node has a given attribute. Attributes are case-sensitive. */
  function exists(att:String): Bool

  /** Returns the first child node. */
  function firstChild(): Xml

  /** Returns the first child node which is an Element. */
  function firstElement(): Xml

  /** Get the given attribute of an Element node. Returns null if not found. Attributes are case-sensitive. */
  function get(att:String): String

  /** Inserts a child at the given position among the other childs. A child node can only be inside one given parent node, which is indicated by the [parent] property. If the child is already inside this Document or Element, it will be moved to the new position among the Document or Element's children. If the child node was previously inside a different node, it will be moved to this Document or Element. */
  function insertChild(x:Xml, pos:Int): Void

  /** Returns an iterator of all child nodes. Only works if the current node is an Element or a Document. */
  function iterator(): Iterator<Xml>

  /** Removes an attribute for an Element node. Attributes are case-sensitive. */
  function remove(att:String): Void

  /** Removes a child from the Document or Element. Returns true if the child was successfuly removed. */
  function removeChild(x:Xml): Bool

  /** Set the given attribute value for an Element node. Attributes are case-sensitive. */
  function set(att:String, value:String): Void

  /** Returns a String representation of the Xml node. */
  function toString(): String

}
