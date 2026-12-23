import groovy.swing.factory.ListFactory;

/** Use `groovy.swing.factory.ListFactory` to access these members. */
class ListFactory {

  /** Creates the node handled by this factory. */
  Object newInstance(FactoryBuilderSupport builder, Object name, Object value, Map attributes);

  /** Handles custom node attributes before default bean processing. */
  boolean onHandleNodeAttributes(FactoryBuilderSupport builder, Object node, Map attributes);

}
