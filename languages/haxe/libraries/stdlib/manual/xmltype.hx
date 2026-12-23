import Xml.XmlType;

/** Xml node types. */
class XmlType {

  /** Use `XmlType.toString(this:Int):String` in the `Xml.XmlType` API. */
  static function toString(this:Int): String

  /** Represents XML character data type. */
  var CData: XmlType = 2

  /** Represents an XML comment type. */
  var Comment: XmlType = 3

  /** Represents an XML doctype element type. */
  var DocType: XmlType = 4

  /** Represents an XML document type. */
  var Document: XmlType = 6

  /** Represents an XML element type. */
  var Element: XmlType = 0

  /** Represents XML parsed character data type. */
  var PCData: XmlType = 1

  /** Represents an XML processing instruction type. */
  var ProcessingInstruction: XmlType = 5

}
