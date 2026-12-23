import groovy.swing.factory.TDFactory;

/** Use `groovy.swing.factory.TDFactory` to access these members. */
class TDFactory {

  /** Creates the node handled by this factory. */
  Object newInstance(FactoryBuilderSupport builder, Object name, Object value, Map attributes);

  /** Attaches a child node to its parent. */
  void setChild(FactoryBuilderSupport builder, Object parent, Object child);

}
