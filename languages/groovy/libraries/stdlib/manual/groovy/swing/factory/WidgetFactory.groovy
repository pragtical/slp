import groovy.swing.factory.WidgetFactory;

/** Use `groovy.swing.factory.WidgetFactory` to access these members. */
class WidgetFactory {

  /** Indicates whether nodes created by this factory accept children. */
  boolean isLeaf();

  /** Creates the node handled by this factory. */
  Object newInstance(FactoryBuilderSupport builder, Object name, Object value, Map attributes);

  /** Attaches a child node to its parent. */
  void setChild(FactoryBuilderSupport builder, Object parent, Object child);

}
