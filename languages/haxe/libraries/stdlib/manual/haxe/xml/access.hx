import haxe.xml.Access;

/** The haxe.xml.Access API helps providing a fast dot-syntax access to the most common Xml methods. */
class Access {

  /** Access to a given attribute. */
  static var att: AttribAccess

  /** The list of all sub-elements which are the nodes with type Xml.Element. */
  static var elements: Iterator<Access>

  /** Check the existence of an attribute with the given name. */
  static var has: HasAttribAccess

  /** Check the existence of a sub node with the given name. */
  static var hasNode: HasNodeAccess

  /** The inner PCDATA or CDATA of the node. */
  static var innerData: String

  /** The XML string built with all the sub nodes, excluding the current one. */
  static var innerHTML: String

  /** The name of the current element. This is the same as Xml.nodeName. */
  static var name: String

  /** Access to the first sub element with the given name. */
  static var node: NodeAccess

  /** Access to the List of elements with the given name. */
  static var nodes: NodeListAccess

  /** Use `Access.x:Xml` in the `haxe.xml.Access` API. */
  static var x: Xml

  /** Use `Access.get_x(this:Xml):Xml` in the `haxe.xml.Access` API. */
  static function get_x(this:Xml): Xml

}
