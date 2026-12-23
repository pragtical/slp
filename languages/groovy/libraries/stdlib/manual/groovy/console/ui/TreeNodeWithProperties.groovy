import groovy.console.ui.TreeNodeWithProperties;

/** Use `groovy.console.ui.TreeNodeWithProperties` to access these members. */
class TreeNodeWithProperties {

  /** Returns the value of the named property. */
  String getPropertyValue(String name);

  /** Indicates whether this node represents a class node. */
  boolean isClassNode();

  /** Indicates whether this node represents a method or constructor node. */
  boolean isMethodNode();

}
