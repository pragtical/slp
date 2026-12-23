import groovy.console.TextTreeNodeMaker;

/** Use `groovy.console.TextTreeNodeMaker` to access these members. */
class TextTreeNodeMaker {

  /** Creates a text node without additional metadata. */
  TextNode makeNode(Object userObject);

  /** Creates a text node with additional metadata. */
  TextNode makeNodeWithProperties(Object userObject, List<List<?>> properties);

}
