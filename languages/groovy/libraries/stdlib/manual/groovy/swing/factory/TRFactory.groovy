import groovy.swing.factory.TRFactory;

/** Use `groovy.swing.factory.TRFactory` to access these members. */
class TRFactory {

  /** Creates the node handled by this factory. */
  Object newInstance(FactoryBuilderSupport builder, Object name, Object value, Map attributes);

  /** Finalizes a node after its children have been processed. */
  void onNodeCompleted(FactoryBuilderSupport builder, Object parent, Object node);

}
