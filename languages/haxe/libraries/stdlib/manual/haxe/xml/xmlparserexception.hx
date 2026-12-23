import haxe.xml.Parser.XmlParserException;

/** Import `haxe.xml.Parser.XmlParserException` to access its members. */
class XmlParserException {

  /** Use `XmlParserException.new(message:String, xml:String, position:Int)` in the `haxe.xml.Parser.XmlParserException` API. */
  function new(message:String, xml:String, position:Int): Void

  /** the line number at which the XML parsing error occurred */
  var lineNumber: Int

  /** the XML parsing error message */
  var message: String

  /** the character position in the XML string at which the parsing error occurred */
  var position: Int

  /** the character position in the reported line at which the parsing error occurred */
  var positionAtLine: Int

  /** the invalid XML string */
  var xml: String

  /** Use `XmlParserException.toString():String` in the `haxe.xml.Parser.XmlParserException` API. */
  function toString(): String

}
