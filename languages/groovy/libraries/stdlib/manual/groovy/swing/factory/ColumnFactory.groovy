import groovy.swing.factory.ColumnFactory;

/** Use `groovy.swing.factory.ColumnFactory` to access these members. */
class ColumnFactory {

  /** Creates the node handled by this factory. */
  Object newInstance(FactoryBuilderSupport builder, Object name, Object value, Map attributes);

  /** Finalizes a node after its children have been processed. */
  void onNodeCompleted(FactoryBuilderSupport builder, Object parent, Object node);

  /** Attaches a child node to its parent. */
  void setChild(FactoryBuilderSupport builder, Object parent, Object child);

}
