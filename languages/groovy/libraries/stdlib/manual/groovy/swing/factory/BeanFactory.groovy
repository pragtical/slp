import groovy.swing.factory.BeanFactory;

/** Use `groovy.swing.factory.BeanFactory` to access these members. */
class BeanFactory {

  /** Indicates whether nodes created by this factory accept children. */
  boolean isLeaf();

  /** Creates the node handled by this factory. */
  Object newInstance(FactoryBuilderSupport builder, Object name, Object value, Map attributes);

}
