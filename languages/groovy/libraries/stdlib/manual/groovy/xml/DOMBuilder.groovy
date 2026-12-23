import groovy.xml.DOMBuilder;

/** Use `groovy.xml.DOMBuilder` to access these members. */
class DOMBuilder {

  /** Creates a non-validating, namespace-aware DOM builder. */
  static DOMBuilder newInstance();

  /** Creates a DOM builder using the requested parser settings. The underlying parser does not allow DOCTYPE declarations. */
  static DOMBuilder newInstance(boolean validating, boolean namespaceAware);

  /** Creates a DOM builder using the requested parser settings, including whether DOCTYPE declarations are permitted in parsed documents. */
  static DOMBuilder newInstance(boolean validating, boolean namespaceAware, boolean allowDocTypeDeclaration);

  /** Creates a DocumentBuilder and uses it to parse the XML text read from the given reader. A non-validating, namespace aware parser which does not allow DOCTYPE declarations is used. */
  static Document parse(Reader reader);

  /** Creates a DocumentBuilder and uses it to parse the XML text read from the given reader, allowing parser validation and namespace awareness to be controlled. Documents are not allowed to contain DOCYTYPE declarations. */
  static Document parse(Reader reader, boolean validating, boolean namespaceAware);

  /** Creates a DocumentBuilder and uses it to parse the XML text read from the given reader, allowing parser validation, namespace awareness and permission of DOCTYPE declarations to be controlled. */
  static Document parse(Reader reader, boolean validating, boolean namespaceAware, boolean allowDocTypeDeclaration);

  /** A helper method to parse the given text as XML. */
  Document parseText(String text);

}
