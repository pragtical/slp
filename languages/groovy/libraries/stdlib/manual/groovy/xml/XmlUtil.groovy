import groovy.xml.XmlUtil;

/** Use `groovy.xml.XmlUtil` to access these members. */
class XmlUtil {

  /** Escape control characters (below 0x20) with their XML entities, e.g. carriage return (Ctrl-M or \r) becomes Notes: */
  static String escapeControlCharacters(String orig);

  /** Escape the following characters {@code " ' & < >} with their XML entities, e.g. "bread" & "butter" becomes "bread" & "butter&quot. Notes: */
  static String escapeXml(String orig);

  /** Streams XML events from the supplied Reader using a hardened StAX XMLInputFactory. The returned stream lazily pulls events; closing the stream closes the underlying reader. */
  static Stream<XMLEvent> events(Reader reader);

  /** Streams XML events from the supplied Reader using a hardened StAX XMLInputFactory. The returned stream lazily pulls events; closing the stream closes the underlying reader. */
  static Stream<XMLEvent> events(Reader reader, boolean allowDocTypeDeclaration);

  /** Factory method to create a SAXParser configured to validate according to a particular schema language and optionally providing the schema sources to validate with. */
  static SAXParser newSAXParser(String schemaLanguage, boolean namespaceAware, boolean validating, boolean allowDoctypeDecl, Source schemas);

  /** Factory method to create a SAXParser configured to validate according to a particular schema language and a File containing the schema to validate against. */
  static SAXParser newSAXParser(String schemaLanguage, boolean namespaceAware, boolean validating, File schema);

  /** Factory method to create a SAXParser configured to validate according to a particular schema language and a URL pointing to the schema to validate against. */
  static SAXParser newSAXParser(String schemaLanguage, boolean namespaceAware, boolean validating, URL schema);

  /** Factory method to create a SAXParser configured to validate according to a particular schema language and optionally providing the schema sources to validate with. */
  static SAXParser newSAXParser(String schemaLanguage, boolean namespaceAware, boolean validating, Source schemas);

  /** Factory method to create a SAXParser configured to validate according to a particular schema language and a File containing the schema to validate against. The created SAXParser will be namespace-aware and not validate against DTDs. */
  static SAXParser newSAXParser(String schemaLanguage, File schema);

  /** Factory method to create a SAXParser configured to validate according to a particular schema language and a URL pointing to the schema to validate against. The created SAXParser will be namespace-aware and not validate against DTDs. */
  static SAXParser newSAXParser(String schemaLanguage, URL schema);

  /** Factory method to create a SAXParser configured to validate according to a particular schema language and optionally providing the schema sources to validate with. The created SAXParser will be namespace-aware and not validate against DTDs. */
  static SAXParser newSAXParser(String schemaLanguage, Source schemas);

  /** Return a pretty String version of the XML content produced by the Writable. */
  static String serialize(Writable writable);

  /** Return a pretty String version of the XML content produced by the Writable using the specified options. */
  static String serialize(Writable writable, SerializeOptions options);

  /** Write a pretty version of the XML content produced by the Writable to the OutputStream. */
  static void serialize(Writable writable, OutputStream os);

  /** Write a pretty version of the XML content produced by the Writable to the OutputStream using the specified options. */
  static void serialize(Writable writable, OutputStream os, SerializeOptions options);

  /** Write a pretty version of the XML content produced by the Writable to the Writer. */
  static void serialize(Writable writable, Writer w);

  /** Return a pretty String version of the Node. */
  static String serialize(Node node);

  /** Return a pretty String version of the Node using the specified options. */
  static String serialize(Node node, SerializeOptions options);

  /** Write a pretty version of the Node to the OutputStream. */
  static void serialize(Node node, OutputStream os);

  /** Write a pretty version of the Node to the OutputStream using the specified options. */
  static void serialize(Node node, OutputStream os, SerializeOptions options);

  /** Write a pretty version of the Node to the Writer. */
  static void serialize(Node node, Writer w);

  /** Return a pretty version of the GPathResult. */
  static String serialize(GPathResult node);

  /** Return a pretty String version of the GPathResult using the specified options. */
  static String serialize(GPathResult node, SerializeOptions options);

  /** Write a pretty version of the GPathResult to the OutputStream. */
  static void serialize(GPathResult node, OutputStream os);

  /** Write a pretty version of the GPathResult to the OutputStream using the specified options. */
  static void serialize(GPathResult node, OutputStream os, SerializeOptions options);

  /** Write a pretty version of the GPathResult to the Writer. */
  static void serialize(GPathResult node, Writer w);

  /** Return a pretty version of the XML content contained in the given String. */
  static String serialize(String xmlString);

  /** Return a pretty version of the XML content contained in the given String. */
  static String serialize(String xmlString, boolean allowDocTypeDeclaration);

  /** Return a pretty version of the XML content contained in the given String using the specified options. */
  static String serialize(String xmlString, SerializeOptions options);

  /** Write a pretty version of the given XML string to the OutputStream. */
  static void serialize(String xmlString, OutputStream os);

  /** Write a pretty version of the given XML string to the OutputStream. */
  static void serialize(String xmlString, OutputStream os, boolean allowDocTypeDeclaration);

  /** Write a pretty version of the given XML string to the OutputStream using the specified options. */
  static void serialize(String xmlString, OutputStream os, SerializeOptions options);

  /** Write a pretty version of the given XML string to the Writer. */
  static void serialize(String xmlString, Writer w);

  /** Write a pretty version of the given XML string to the Writer. */
  static void serialize(String xmlString, Writer w, boolean allowDocTypeDeclaration);

  /** Return a pretty String version of the Element. */
  static String serialize(Element element);

  /** Return a pretty String version of the Element. */
  static String serialize(Element element, boolean allowDocTypeDeclaration);

  /** Return a pretty String version of the Element using the specified options. */
  static String serialize(Element element, SerializeOptions options);

  /** Write a pretty version of the Element to the OutputStream. */
  static void serialize(Element element, OutputStream os);

  /** Write a pretty version of the Element to the OutputStream. */
  static void serialize(Element element, OutputStream os, boolean allowDocTypeDeclaration);

  /** Write a pretty version of the Element to the OutputStream using the specified options. */
  static void serialize(Element element, OutputStream os, SerializeOptions options);

  /** Write a pretty version of the Element to the Writer. */
  static void serialize(Element element, Writer w);

  /** Write a pretty version of the Element to the Writer. */
  static void serialize(Element element, Writer w, boolean allowDocTypeDeclaration);

  /** Attempts to set a feature on the document builder factory and ignores unsupported features. */
  static void setFeatureQuietly(DocumentBuilderFactory factory, String feature, boolean value);

  /** Attempts to set a feature on the SAX parser factory and ignores unsupported features. */
  static void setFeatureQuietly(SAXParserFactory factory, String feature, boolean value);

  /** Attempts to set a feature on the transformer factory and ignores unsupported features. */
  static void setFeatureQuietly(TransformerFactory factory, String feature, boolean value);

  /** Streams matching subtrees from a (potentially very large) XML document as DOM Nodes. Each emitted node is the root of one complete element matching localName; matching is performed on local name only (any namespace). */
  static Stream<Node> streamElements(Reader reader, String localName);

  /** Streams matching subtrees from a (potentially very large) XML document as DOM Nodes. Matching is namespace-qualified. */
  static Stream<Node> streamElements(Reader reader, String namespaceURI, String localName);

  /** Streams matching subtrees from a (potentially very large) XML document as DOM Nodes. Matching is namespace-qualified. */
  static Stream<Node> streamElements(Reader reader, String namespaceURI, String localName, boolean allowDocTypeDeclaration);

}
