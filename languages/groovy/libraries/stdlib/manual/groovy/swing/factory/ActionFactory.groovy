import groovy.swing.factory.ActionFactory;

/** Use `groovy.swing.factory.ActionFactory` to access these members. */
class ActionFactory {

  /** Capitalizes the first character of the supplied text. */
  String capitalize(String text);

  /** Indicates whether this factory processes child closures itself. */
  boolean isHandlesNodeChildren();

  /** Creates the node handled by this factory. */
  Object newInstance(FactoryBuilderSupport builder, Object name, Object value, Map attributes);

  /** Handles custom node attributes before default bean processing. */
  boolean onHandleNodeAttributes(FactoryBuilderSupport builder, Object action, Map attributes);

  /** Consumes the child closure for this node. */
  boolean onNodeChildren(FactoryBuilderSupport builder, Object node, Closure childContent);

  /** Attaches the current node to its parent when parent-specific handling is required. */
  void setParent(FactoryBuilderSupport builder, Object parent, Object action);

}
