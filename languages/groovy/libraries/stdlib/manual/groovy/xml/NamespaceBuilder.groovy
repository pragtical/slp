import groovy.xml.NamespaceBuilder;

/** Use `groovy.xml.NamespaceBuilder` to access these members. */
class NamespaceBuilder {

  /** Declares multiple namespace mappings at once. */
  NamespaceBuilderSupport declareNamespace(Map ns);

  /** Associates a namespace URI with the default prefix. */
  NamespaceBuilderSupport namespace(String uri);

  /** Associates a namespace URI with the supplied prefix. */
  NamespaceBuilderSupport namespace(String uri, String prefix);

  /** Creates a namespace-aware builder wrapper without any predefined namespace mappings. */
  static NamespaceBuilderSupport newInstance(BuilderSupport builder);

  /** Creates a namespace-aware builder wrapper for a single default namespace URI. */
  static NamespaceBuilderSupport newInstance(BuilderSupport builder, String uri);

  /** Creates a namespace-aware builder wrapper for a single namespace mapping. */
  static NamespaceBuilderSupport newInstance(BuilderSupport builder, String uri, String prefix);

  /** Creates a namespace-aware builder wrapper using the supplied prefix-to-URI mappings. */
  static NamespaceBuilderSupport newInstance(Map nsMap, BuilderSupport builder);

}
