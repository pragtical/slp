import groovy.swing.factory.LayoutFactory;

/** Use `groovy.swing.factory.LayoutFactory` to access these members. */
class LayoutFactory {

  /** Copies layout constants into the builder context. */
  void addLayoutProperties(Object context);

  /** Copies layout constants into the builder context. */
  void addLayoutProperties(Object context, Class layoutClass);

  /** Captures a constraints attribute for later child insertion. */
  static Object constraintsAttributeDelegate(Object builder, Object node, Object attributes);

  /** Returns the container whose layout should be updated. */
  static Container getLayoutTarget(Container parent);

  /** Creates the node handled by this factory. */
  Object newInstance(FactoryBuilderSupport builder, Object name, Object value, Map attributes);

  /** Attaches the current node to its parent when parent-specific handling is required. */
  void setParent(FactoryBuilderSupport builder, Object parent, Object child);

}
