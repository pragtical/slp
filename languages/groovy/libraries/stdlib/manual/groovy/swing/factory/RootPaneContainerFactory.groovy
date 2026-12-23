import groovy.swing.factory.RootPaneContainerFactory;

/** Use `groovy.swing.factory.RootPaneContainerFactory` to access these members. */
class RootPaneContainerFactory {

  /** Initializes common root pane container state and delegates. */
  void handleRootPaneTasks(FactoryBuilderSupport builder, Window container, Map attributes);

  /** Finalizes a node after its children have been processed. */
  void onNodeCompleted(FactoryBuilderSupport builder, Object parent, Object node);

  /** Attaches a child node to its parent. */
  void setChild(FactoryBuilderSupport builder, Object parent, Object child);

}
