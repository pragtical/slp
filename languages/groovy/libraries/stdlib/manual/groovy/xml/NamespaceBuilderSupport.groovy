import groovy.xml.NamespaceBuilderSupport;

/** Use `groovy.xml.NamespaceBuilderSupport` to access these members. */
class NamespaceBuilderSupport {

  /** Replaces the current namespace mappings used to resolve subsequent builder calls. */
  NamespaceBuilderSupport declareNamespace(Map nsMap);

  /** Allow automatic detection of namespace declared in the attributes */
  Object invokeMethod(String methodName, Object args);

  /** Associates the default prefix with the supplied namespace URI. */
  NamespaceBuilderSupport namespace(String namespaceURI);

  /** Associates the supplied prefix with the supplied namespace URI. */
  NamespaceBuilderSupport namespace(String namespaceURI, String prefix);

}
