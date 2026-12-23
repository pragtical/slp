import groovy.swing.factory.CollectionFactory;

/** Use `groovy.swing.factory.CollectionFactory` to access these members. */
class CollectionFactory {

  /** Creates the node handled by this factory. */
  Object newInstance(FactoryBuilderSupport builder, Object name, Object value, Map attributes);

  /** Attaches a child node to its parent. */
  void setChild(FactoryBuilderSupport builder, Object parent, Object child);

}
