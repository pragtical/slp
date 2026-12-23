import groovy.jmx.builder.JmxBeanFactory;

/** Use `groovy.jmx.builder.JmxBeanFactory` to access these members. */
class JmxBeanFactory {

  /** Indicates that the bean node may contain nested configuration nodes. */
  boolean isLeaf();

  /** Creates the meta map used to export a single bean. */
  Object newInstance(FactoryBuilderSupport builder, Object nodeName, Object nodeParam, Map nodeAttributes);

  /** Leaves attribute handling to newInstance(FactoryBuilderSupport, Object, Object, Map). */
  boolean onHandleNodeAttributes(FactoryBuilderSupport builder, Object node, Map nodeAttribs);

  /** Registers the exported bean and adds it to the parent collection when appropriate. */
  void onNodeCompleted(FactoryBuilderSupport builder, Object parentNode, Object thisNode);

}
