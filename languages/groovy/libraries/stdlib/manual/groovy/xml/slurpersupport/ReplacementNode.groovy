import groovy.xml.slurpersupport.ReplacementNode;

/** Use `groovy.xml.slurpersupport.ReplacementNode` to access these members. */
class ReplacementNode {

  /** * Builds this object into the supplied builder. * * */
  void build(GroovyObject builder);

  /** Emits this lazy replacement through the supplied builder. */
  void build(GroovyObject builder, Map namespaceMap, Map<String, String> namespaceTagHints);

  /** Call `ReplacementNode.writeTo(Writer out)`. */
  Writer writeTo(Writer out);

}
