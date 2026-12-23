import groovy.swing.factory.TableFactory;

/** Use `groovy.swing.factory.TableFactory` to access these members. */
class TableFactory {

  /** Creates the node handled by this factory. */
  Object newInstance(FactoryBuilderSupport builder, Object name, Object value, Map attributes);

  /** Attaches a child node to its parent. */
  void setChild(FactoryBuilderSupport builder, Object parent, Object child);

}
