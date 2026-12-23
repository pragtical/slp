import groovy.console.ui.AstBrowserNodeMaker;

/** Use `groovy.console.ui.AstBrowserNodeMaker` to access these members. */
class AstBrowserNodeMaker {

  /** Creates a node for the supplied user object. */
  T makeNode(Object userObject);

  /** Creates a node for the supplied user object and metadata. */
  T makeNodeWithProperties(Object userObject, List<List<?>> properties);

}
