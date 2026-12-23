import groovy.swing.factory.TableLayoutFactory;

/** Use `groovy.swing.factory.TableLayoutFactory` to access these members. */
class TableLayoutFactory {

  /** Creates the node handled by this factory. */
  Object newInstance(FactoryBuilderSupport builder, Object name, Object value, Map attributes);

  /** Attaches the current node to its parent when parent-specific handling is required. */
  void setParent(FactoryBuilderSupport builder, Object parent, Object child);

}
