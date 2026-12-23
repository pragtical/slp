import groovy.swing.factory.SwingBorderFactory;

/** Use `groovy.swing.factory.SwingBorderFactory` to access these members. */
class SwingBorderFactory {

  /** Indicates whether nodes created by this factory accept children. */
  boolean isLeaf();

  /** Handles custom node attributes before default bean processing. */
  boolean onHandleNodeAttributes(FactoryBuilderSupport builder, Object node, Map attributes);

  /** Attaches the current node to its parent when parent-specific handling is required. */
  void setParent(FactoryBuilderSupport builder, Object parent, Object child);

}
