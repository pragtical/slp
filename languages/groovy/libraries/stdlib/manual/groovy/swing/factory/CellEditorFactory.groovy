import groovy.swing.factory.CellEditorFactory;

/** Use `groovy.swing.factory.CellEditorFactory` to access these members. */
class CellEditorFactory {

  /** Creates the node handled by this factory. */
  Object newInstance(FactoryBuilderSupport builder, Object name, Object value, Map attributes);

  /** Finalizes a node after its children have been processed. */
  void onNodeCompleted(FactoryBuilderSupport builder, Object parent, Object node);

  /** Attaches a child node to its parent. */
  void setChild(FactoryBuilderSupport builder, Object parent, Object child);

}
