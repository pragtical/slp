import groovy.xml.XmlParser;

/** Use `groovy.xml.XmlParser` to access these members. */
class XmlParser {

  /** Buffers character data until the enclosing element boundary is reached. */
  void characters(char[] buffer, int start, int length);

  /** Completes the current parse and clears the internal element stack. */
  void endDocument();

  /** Flushes buffered text and pops the current element when its end tag is seen. */
  void endElement(String namespaceURI, String localName, String qName);

  /** Receives namespace prefix scope end notifications. The default implementation performs no action. */
  void endPrefixMapping(String prefix);

  /** Returns the document locator last provided by SAX. */
  Locator getDocumentLocator();

  /** Returns the SAX DTD handler configured on the underlying reader. */
  DTDHandler getDTDHandler();

  /** Returns the SAX entity resolver configured on the underlying reader. */
  EntityResolver getEntityResolver();

  /** Returns the SAX error handler configured on the underlying reader. */
  ErrorHandler getErrorHandler();

  /** Looks up a SAX feature on the underlying reader. */
  boolean getFeature(String uri);

  /** Looks up a SAX property on the underlying reader. */
  Object getProperty(String uri);

  /** Receives ignorable whitespace and optionally preserves it as text content. */
  void ignorableWhitespace(char[] buffer, int start, int len);

  /** Determine if DOCTYPE declarations are allowed. */
  boolean isAllowDocTypeDeclaration();

  /** Returns the current keep ignorable whitespace setting. */
  boolean isKeepIgnorableWhitespace();

  /** Determine if namespace handling is enabled. */
  boolean isNamespaceAware();

  /** Returns the current trim whitespace setting. */
  boolean isTrimWhitespace();

  /** Determine if the parser validates documents. */
  boolean isValidating();

  /** Parses the content of the given file as XML turning it into a tree of Nodes. */
  Node parse(File file);

  /** Parse the content of the specified input stream into a tree of Nodes. */
  Node parse(InputStream input);

  /** Parse the content of the specified reader into a tree of Nodes. */
  Node parse(Reader in);

  /** Parse the content of the specified URI into a tree of Nodes. */
  Node parse(String uri);

  /** Parses the content of the file at the given path as XML turning it into a tree of Nodes. */
  Node parse(Path path);

  /** Parse the content of the specified input source into a tree of Nodes. */
  Node parse(InputSource input);

  /** Parse XML from a file into a typed object. Requires jackson-databind on the classpath for type conversion. */
  <T> public T parseAs(Class<T> type, File file);

  /** Parse XML from an input stream into a typed object. Requires jackson-databind on the classpath for type conversion. */
  <T> public T parseAs(Class<T> type, InputStream stream);

  /** Parse XML from a reader into a typed object. Requires jackson-databind on the classpath for type conversion. */
  <T> public T parseAs(Class<T> type, Reader reader);

  /** Parse XML from a path into a typed object. Requires jackson-databind on the classpath for type conversion. */
  <T> public T parseAs(Class<T> type, Path path);

  /** A helper method to parse the given text as XML. */
  Node parseText(String text);

  /** Parse the content of the specified XML text into a typed object. Requires jackson-databind on the classpath for type conversion. Supports @JsonProperty and @JsonFormat annotations. */
  <T> public T parseTextAs(Class<T> type, String text);

  /** Receives processing instruction callbacks. The default implementation ignores processing instructions. */
  void processingInstruction(String target, String data);

  /** Enable and/or disable DOCTYPE declaration support. Must be set before the first parse call. */
  void setAllowDocTypeDeclaration(boolean allowDocTypeDeclaration);

  /** Stores the locator supplied by SAX for later diagnostics or subclass use. */
  void setDocumentLocator(Locator locator);

  /** Sets the SAX DTD handler on the underlying reader. */
  void setDTDHandler(DTDHandler dtdHandler);

  /** Sets the SAX entity resolver on the underlying reader. */
  void setEntityResolver(EntityResolver entityResolver);

  /** Sets the SAX error handler on the underlying reader. */
  void setErrorHandler(ErrorHandler errorHandler);

  /** Enables or disables a SAX feature on the underlying reader. */
  void setFeature(String uri, boolean value);

  /** Sets the keep ignorable whitespace setting value. */
  void setKeepIgnorableWhitespace(boolean keepIgnorableWhitespace);

  /** Enable and/or disable namespace handling. Must be set before the first parse call. */
  void setNamespaceAware(boolean namespaceAware);

  /** Sets a SAX property on the underlying reader. */
  void setProperty(String uri, Object value);

  /** Sets the trim whitespace setting value. */
  void setTrimWhitespace(boolean trimWhitespace);

  /** Enable and/or disable validation. Must be set before the first parse call. */
  void setValidating(boolean validating);

  /** Receives skipped entity notifications. The default implementation performs no action. */
  void skippedEntity(String name);

  /** Resets the current root node before SAX events for a new document begin. */
  void startDocument();

  /** Creates a new Node for the current element and pushes it onto the parse stack. */
  void startElement(String namespaceURI, String localName, String qName, Attributes list);

  /** Receives namespace prefix mapping notifications. The default implementation does not retain separate prefix state. */
  void startPrefixMapping(String prefix, String namespaceURI);

}
