import groovy.swing.factory.CellEditorGetValueFactory;

/** Use `groovy.swing.factory.CellEditorGetValueFactory` to access these members. */
class CellEditorGetValueFactory {

  /** Indicates whether this factory processes child closures itself. */
  boolean isHandlesNodeChildren();

  /** Creates the node handled by this factory. */
  Object newInstance(FactoryBuilderSupport builder, Object name, Object value, Map attributes);

  /** Consumes the child closure for this node. */
  boolean onNodeChildren(FactoryBuilderSupport builder, Object node, Closure childContent);

}
