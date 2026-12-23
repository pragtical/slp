import haxe.xml.Parser;
/** Parse XML text into a document tree. Malformed markup can raise an exception. */
class Parser {

  /** the XML parsing error message */
  var message: String

  /** the line number at which the XML parsing error occurred */
  var lineNumber: Int

  /** the character position in the reported line at which the parsing error occurred */
  var positionAtLine: Int

  /** the character position in the XML string at which the parsing error occurred */
  var position: Int

  /** the invalid XML string */
  var xml: String
}
