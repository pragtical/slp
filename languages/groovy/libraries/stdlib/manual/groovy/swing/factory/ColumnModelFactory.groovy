import groovy.swing.factory.ColumnModelFactory;

/** Use `groovy.swing.factory.ColumnModelFactory` to access these members. */
class ColumnModelFactory {

  /** Creates the node handled by this factory. */
  Object newInstance(FactoryBuilderSupport builder, Object name, Object value, Map attributes);

  /** Finalizes a node after its children have been processed. */
  void onNodeCompleted(FactoryBuilderSupport builder, Object parent, Object node);

}
