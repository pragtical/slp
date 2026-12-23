import groovy.jmx.builder.JmxTimerFactory;

/** Use `groovy.jmx.builder.JmxTimerFactory` to access these members. */
class JmxTimerFactory {

  /** Indicates that the timer node is terminal. */
  boolean isLeaf();

  /** Creates and registers a JMX timer. */
  Object newInstance(FactoryBuilderSupport builder, Object nodeName, Object nodeParam, Map nodeAttribs);

  /** Leaves attribute handling to newInstance(FactoryBuilderSupport, Object, Object, Map). */
  boolean onHandleNodeAttributes(FactoryBuilderSupport builder, Object node, Map nodeAttribs);

  /** Adds the created timer to its parent collection when one exists. */
  void onNodeCompleted(FactoryBuilderSupport builder, Object parentNode, Object thisNode);

}
