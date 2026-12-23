import groovy.xml.XmlSlurper;

/** Use `groovy.xml.XmlSlurper` to access these members. */
class XmlSlurper {

  /** Buffers character data until the surrounding element boundary is reached. */
  void characters(char[] ch, int start, int length);

  /** Receives the end-of-document callback. The built tree remains available through the one-shot getDocument() result. */
  void endDocument();

  /** Flushes buffered text and restores the parent node when an end tag is reached. */
  void endElement(String namespaceURI, String localName, String qName);

  /** Call `XmlSlurper.getDocument()`. */
  GPathResult getDocument();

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

  /** Call `XmlSlurper.isKeepIgnorableWhitespace()`. */
  boolean isKeepIgnorableWhitespace();

  /** Determine if namespace handling is enabled. */
  boolean isNamespaceAware();

  /** Determine if the parser validates documents. */
  boolean isValidating();

  /** Parses the content of the given file as XML turning it into a GPathResult object */
  GPathResult parse(File file);

  /** Parse the content of the specified input stream into an GPathResult Object. Note that using this method will not provide the parser with any URI for which to find DTDs etc. It is up to you to close the InputStream after parsing is complete (if required). */
  GPathResult parse(InputStream input);

  /** Parse the content of the specified reader into a GPathResult Object. Note that using this method will not provide the parser with any URI for which to find DTDs etc. It is up to you to close the Reader after parsing is complete (if required). */
  GPathResult parse(Reader in);

  /** Parse the content of the specified URI into a GPathResult Object */
  GPathResult parse(String uri);

  /** Parses the content of the file at the given path as XML turning it into a GPathResult object */
  GPathResult parse(Path path);

  /** Parse the content of the specified input source into a GPathResult object */
  GPathResult parse(InputSource input);

  /** A helper method to parse the given text as XML */
  GPathResult parseText(String text);

  /** Enable and/or disable DOCTYPE declaration support. Must be set before the first parse call. */
  void setAllowDocTypeDeclaration(boolean allowDocTypeDeclaration);

  /** Sets the SAX DTD handler on the underlying reader. */
  void setDTDHandler(DTDHandler dtdHandler);

  /** Installs an EntityResolver that resolves an entity's system identifier against the supplied URL as the base for relative system identifiers. */
  void setEntityBaseUrl(URL base);

  /** Sets the SAX entity resolver on the underlying reader. */
  void setEntityResolver(EntityResolver entityResolver);

  /** Sets the SAX error handler on the underlying reader. */
  void setErrorHandler(ErrorHandler errorHandler);

  /** Enables or disables a SAX feature on the underlying reader. */
  void setFeature(String uri, boolean value);

  /** Call `XmlSlurper.setKeepIgnorableWhitespace(boolean keepIgnorableWhitespace)`. */
  void setKeepIgnorableWhitespace(boolean keepIgnorableWhitespace);

  /** Call `XmlSlurper.setKeepWhitespace(boolean keepWhitespace)`. */
  @Deprecatedpublic void setKeepWhitespace(boolean keepWhitespace);

  /** Enable and/or disable namespace handling. Must be set before the first parse call. */
  void setNamespaceAware(boolean namespaceAware);

  /** Sets a SAX property on the underlying reader. */
  void setProperty(String uri, Object value);

  /** Enable and/or disable validation. Must be set before the first parse call. */
  void setValidating(boolean validating);

  /** Resets the current slurped document before SAX events for a new parse begin. */
  void startDocument();

  /** Creates a slurper node for the current element and pushes it onto the parse stack. */
  void startElement(String namespaceURI, String localName, String qName, Attributes atts);

  /** Records namespace prefix hints for later GPathResult navigation. */
  void startPrefixMapping(String tag, String uri);

}
