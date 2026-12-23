import groovy.jmx.builder.JmxEmitterFactory;

/** Use `groovy.jmx.builder.JmxEmitterFactory` to access these members. */
class JmxEmitterFactory {

  /** Indicates that the emitter node is terminal. */
  boolean isLeaf();

  /** Creates and registers an event emitter. */
  Object newInstance(FactoryBuilderSupport builder, Object nodeName, Object nodeParam, Map nodeAttribs);

  /** Leaves attribute handling to newInstance(FactoryBuilderSupport, Object, Object, Map). */
  boolean onHandleNodeAttributes(FactoryBuilderSupport builder, Object node, Map nodeAttribs);

  /** Adds the created emitter to its parent collection when one exists. */
  void onNodeCompleted(FactoryBuilderSupport builder, Object parentNode, Object thisNode);

}
