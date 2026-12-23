import groovy.console.ui.text.StructuredSyntaxHandler;

/** Use `groovy.console.ui.text.StructuredSyntaxHandler` to access these members. */
class StructuredSyntaxHandler {

  /** Receive notification of character data inside an element. */
  void characters(char[] ch, int start, int length);

  /** Receive notification of the end of the document. */
  void endDocument();

  /** Receive notification of the end of an element. */
  void endElement(String uri, String localName, String qName);

  /** Receive notification of a recoverable parser error. */
  void error(SAXParseException e);

  /** Receive notification of the beginning of the document. */
  void startDocument();

  /** Receive notification of the start of an element. */
  void startElement(String uri, String localName, String qName, Attributes attributes);

}
