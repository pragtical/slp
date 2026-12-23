import groovy.swing.factory.GridBagFactory;

/** Use `groovy.swing.factory.GridBagFactory` to access these members. */
class GridBagFactory {

  /** Copies GridBagConstraints constants into the builder context. */
  void addLayoutProperties(Object context);

  /** Call `GridBagFactory.extractAttribute(Map attrs, String name, Class type)`. */
  static Object extractAttribute(Map attrs, String name, Class type);

  /** Collects GridBagConstraints values from child attributes when the current parent uses a GridBagLayout. */
  static void processGridBagConstraintsAttributes(FactoryBuilderSupport builder, Object node, Map attributes);

}
