import groovy.console.TextNode;

/** Use `groovy.console.TextNode` to access these members. */
class TextNode {

  /** Adds a child node. */
  void add(TextNode child);

  /** Sets the parent node. */
  void setParent(TextNode newParent);

  /** Returns the display text for this node. */
  String toString();

}
