import groovy.swing.factory.RendererUpdateFactory;

/** Use `groovy.swing.factory.RendererUpdateFactory` to access these members. */
class RendererUpdateFactory {

  /** Indicates whether this factory processes child closures itself. */
  boolean isHandlesNodeChildren();

  /** Creates the node handled by this factory. */
  Object newInstance(FactoryBuilderSupport builder, Object name, Object value, Map attributes);

  /** Consumes the child closure for this node. */
  boolean onNodeChildren(FactoryBuilderSupport builder, Object node, Closure childContent);

}
