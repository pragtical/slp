import groovy.jmx.builder.JmxBeansFactory;

/** Use `groovy.jmx.builder.JmxBeansFactory` to access these members. */
class JmxBeansFactory {

  /** Indicates that the beans node is terminal. */
  boolean isLeaf();

  /** Creates meta maps for each target in the supplied list. */
  Object newInstance(FactoryBuilderSupport builder, Object nodeName, Object nodeParam, Map nodeAttribs);

  /** Leaves attribute handling to newInstance(FactoryBuilderSupport, Object, Object, Map). */
  boolean onHandleNodeAttributes(FactoryBuilderSupport builder, Object node, Map nodeAttribs);

  /** Registers each exported bean and adds successful registrations to the parent collection. */
  void onNodeCompleted(FactoryBuilderSupport builder, Object parentNode, Object thisNode);

}
