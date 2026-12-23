import groovy.console.ui.SwingTreeNodeMaker;

/** Use `groovy.console.ui.SwingTreeNodeMaker` to access these members. */
class SwingTreeNodeMaker {

  /** Creates a Swing tree node without metadata. */
  DefaultMutableTreeNode makeNode(Object userObject);

  /** Creates a Swing tree node with metadata. */
  DefaultMutableTreeNode makeNodeWithProperties(Object userObject, List<List<?>> properties);

}
