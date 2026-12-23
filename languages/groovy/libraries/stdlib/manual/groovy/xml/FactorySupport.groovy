import groovy.xml.FactorySupport;

/** Use `groovy.xml.FactorySupport` to access these members. */
class FactorySupport {

  /** Creates a new hardened DocumentBuilderFactory. */
  static DocumentBuilderFactory createDocumentBuilderFactory();

  /** Creates a new hardened DocumentBuilderFactory. */
  static DocumentBuilderFactory createDocumentBuilderFactory(boolean allowDocTypeDeclaration);

  /** Creates a SAXParser from the supplied factory, bounded by DEFAULT_MAX_ELEMENT_DEPTH. */
  static SAXParser createSaxParser(SAXParserFactory factory);

  /** Creates a new hardened SAXParserFactory. */
  static SAXParserFactory createSaxParserFactory();

  /** Creates a new hardened SAXParserFactory. */
  static SAXParserFactory createSaxParserFactory(boolean allowDocTypeDeclaration);

  /** Creates a new hardened SchemaFactory for the requested schema language. */
  static SchemaFactory createSchemaFactory(String schemaLanguage);

  /** Creates a new hardened TransformerFactory. */
  static TransformerFactory createTransformerFactory(boolean allowDocTypeDeclaration, boolean allowExternalResources);

  /** Creates a new hardened XMLInputFactory for StAX parsing. */
  static XMLInputFactory createXMLInputFactory();

  /** Creates a new hardened XMLInputFactory for StAX parsing. */
  static XMLInputFactory createXMLInputFactory(boolean allowDocTypeDeclaration);

  /** Creates a new hardened XPathFactory. */
  static XPathFactory createXPathFactory();

}
