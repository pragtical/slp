import groovy.util.AbstractFactory;

/** Use `groovy.util.AbstractFactory` to access these members. */
class AbstractFactory {

  /** * Does this factory "Own" its child closure. * * */
  boolean isHandlesNodeChildren();

  /** Call `AbstractFactory.isLeaf()`. */
  boolean isLeaf();

  /** * Called when a factory is registered to a builder * */
  void onFactoryRegistration(FactoryBuilderSupport builder, String registeredName, String group);

  /** Call `AbstractFactory.onHandleNodeAttributes(FactoryBuilderSupport builder, Object node, Map attributes)`. */
  boolean onHandleNodeAttributes(FactoryBuilderSupport builder, Object node, Map attributes);

  /** * Only called if it isLeaf is false and isHandlesNodeChildren is true * */
  boolean onNodeChildren(FactoryBuilderSupport builder, Object node, Closure childContent);

  /** Call `AbstractFactory.onNodeCompleted(FactoryBuilderSupport builder, Object parent, Object node)`. */
  void onNodeCompleted(FactoryBuilderSupport builder, Object parent, Object node);

  /** * Notifies the parent that a child node was created. * * */
  void setChild(FactoryBuilderSupport builder, Object parent, Object child);

  /** * Connects a child node to its parent. * * */
  void setParent(FactoryBuilderSupport builder, Object parent, Object child);

}
