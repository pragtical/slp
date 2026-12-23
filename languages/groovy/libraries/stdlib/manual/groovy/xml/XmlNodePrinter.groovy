import groovy.xml.XmlNodePrinter;

/** Use `groovy.xml.XmlNodePrinter` to access these members. */
class XmlNodePrinter {

  /** Get Quote to use when printing attributes. */
  String getQuote();

  /** Whether empty elements are expanded from <tagName/> to <tagName></tagName>. */
  boolean isExpandEmptyElements();

  /** Check if namespace handling is enabled. Defaults to true. */
  boolean isNamespaceAware();

  /** Check if whitespace preservation is enabled. Defaults to false. */
  boolean isPreserveWhitespace();

  /** Returns the namespace URI currently registered for the supplied prefix. */
  String getNamespace(String prefix);

  /** Checks whether a prefix is already registered for the supplied namespace URI. */
  boolean isPrefixRegistered(String prefix, String uri);

  /** Records a namespace prefix mapping if it has not already been registered. */
  void registerNamespacePrefix(String prefix, String uri);

  /** Prints the supplied node and its descendants. */
  void print(Node node);

  /** Whether empty elements are expanded from <tagName/> to <tagName></tagName>. */
  void setExpandEmptyElements(boolean expandEmptyElements);

  /** Enable and/or disable namespace handling. */
  void setNamespaceAware(boolean namespaceAware);

  /** Enable and/or disable preservation of whitespace. */
  void setPreserveWhitespace(boolean preserveWhitespace);

  /** Set Quote to use when printing attributes. */
  void setQuote(String quote);

}
