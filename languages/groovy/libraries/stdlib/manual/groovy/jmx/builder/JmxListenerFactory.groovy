import groovy.jmx.builder.JmxListenerFactory;

/** Use `groovy.jmx.builder.JmxListenerFactory` to access these members. */
class JmxListenerFactory {

  /** Indicates that the listener node is terminal. */
  boolean isLeaf();

  /** Creates and registers a listener description. */
  Object newInstance(FactoryBuilderSupport builder, Object nodeName, Object nodeParam, Map nodeAttribs);

  /** Leaves attribute handling to newInstance(FactoryBuilderSupport, Object, Object, Map). */
  boolean onHandleNodeAttributes(FactoryBuilderSupport builder, Object node, Map nodeAttribs);

  /** Adds the created listener metadata to its parent collection when one exists. */
  void onNodeCompleted(FactoryBuilderSupport builder, Object parentNode, Object thisNode);

}
