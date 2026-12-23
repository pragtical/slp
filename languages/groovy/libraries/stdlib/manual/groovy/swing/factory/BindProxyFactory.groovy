import groovy.swing.factory.BindProxyFactory;

/** Use `groovy.swing.factory.BindProxyFactory` to access these members. */
class BindProxyFactory {

  /** Indicates whether nodes created by this factory accept children. */
  boolean isLeaf();

  /** Creates the node handled by this factory. */
  Object newInstance(FactoryBuilderSupport builder, Object name, Object value, Map attributes);

  /** Finalizes a node after its children have been processed. */
  void onNodeCompleted(FactoryBuilderSupport builder, Object parent, Object node);

}
