import groovy.jmx.builder.JmxServerConnectorFactory;

/** Use `groovy.jmx.builder.JmxServerConnectorFactory` to access these members. */
class JmxServerConnectorFactory {

  /** Indicates that the connector server node may contain children. */
  boolean isLeaf();

  /** Creates a server connector for the supplied connection settings. */
  Object newInstance(FactoryBuilderSupport builder, Object nodeName, Object nodeArgs, Map nodeAttribs);

  /** Consumes node attributes without additional processing. */
  boolean onHandleNodeAttributes(FactoryBuilderSupport builder, Object node, Map nodeAttribs);

  /** Completes connector server node creation. */
  void onNodeCompleted(FactoryBuilderSupport builder, Object parentNode, Object thisNode);

}
