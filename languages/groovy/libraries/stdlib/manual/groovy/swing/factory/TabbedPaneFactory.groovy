import groovy.swing.factory.TabbedPaneFactory;

/** Use `groovy.swing.factory.TabbedPaneFactory` to access these members. */
class TabbedPaneFactory {

  /** Collects tab metadata from a child component before it is added to the pane. */
  static void inspectChild(FactoryBuilderSupport builder, Object node, Map attributes);

  /** Creates the node handled by this factory. */
  Object newInstance(FactoryBuilderSupport builder, Object name, Object value, Map attributes);

  /** Finalizes a node after its children have been processed. */
  void onNodeCompleted(FactoryBuilderSupport builder, Object parent, Object node);

  /** Attaches a child node to its parent. */
  void setChild(FactoryBuilderSupport builder, Object parent, Object child);

}
