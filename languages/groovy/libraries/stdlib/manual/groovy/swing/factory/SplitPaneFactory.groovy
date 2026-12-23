import groovy.swing.factory.SplitPaneFactory;

/** Use `groovy.swing.factory.SplitPaneFactory` to access these members. */
class SplitPaneFactory {

  /** Creates the node handled by this factory. */
  Object newInstance(FactoryBuilderSupport builder, Object name, Object value, Map attributes);

  /** Attaches a child node to its parent. */
  void setChild(FactoryBuilderSupport factory, Object parent, Object child);

}
