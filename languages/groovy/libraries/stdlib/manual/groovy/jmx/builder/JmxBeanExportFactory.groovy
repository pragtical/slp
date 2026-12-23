import groovy.jmx.builder.JmxBeanExportFactory;

/** Use `groovy.jmx.builder.JmxBeanExportFactory` to access these members. */
class JmxBeanExportFactory {

  /** Indicates that the export node may contain children. */
  boolean isLeaf();

  /** Creates the export container and captures its registration policy. */
  Object newInstance(FactoryBuilderSupport builder, Object nodeName, Object nodeArgs, Map nodeAttribs);

  /** Consumes node attributes without additional processing. */
  boolean onHandleNodeAttributes(FactoryBuilderSupport builder, Object node, Map nodeAttribs);

}
