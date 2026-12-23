import groovy.swing.factory.ButtonGroupFactory;

/** Use `groovy.swing.factory.ButtonGroupFactory` to access these members. */
class ButtonGroupFactory {

  /** Applies a button group supplied through child attributes. */
  static Object buttonGroupAttributeDelegate(Object builder, Object node, Object attributes);

  /** Creates the node handled by this factory. */
  Object newInstance(FactoryBuilderSupport builder, Object name, Object value, Map attributes);

}
